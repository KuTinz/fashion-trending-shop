package com.example.shop.web;

import com.example.shop.dao.OrderDAO;
import com.example.shop.dao.OrderDAO.OrderLine;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet(name = "CheckoutSuccessServlet", urlPatterns = {"/checkout-success"})
public class CheckoutSuccessServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String sMaHd = req.getParameter("maHd");
        long maHd = 0L;
        try { maHd = Long.parseLong(sMaHd); } catch (Exception ignore) {}

        if (maHd <= 0) {
            // Không có mã đơn -> về giỏ
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        try {
            List<OrderLine> lines = orderDAO.getOrderLines(maHd);
            BigDecimal total = orderDAO.getOrderTotal(maHd);

            req.setAttribute("orderNo", "HD" + maHd);
            req.setAttribute("dbItems", lines);
            req.setAttribute("dbTotal", total);

            req.getRequestDispatcher("/WEB-INF/views/checkout-success.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
