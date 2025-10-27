package com.example.shop.web;

import com.example.shop.dao.OrderDAO;
import com.example.shop.model.CartItem;
import com.example.shop.service.CartService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {
    private final CartService cartService = new CartService();
    private final OrderDAO orderDAO = new OrderDAO();

    // HIỂN THỊ FORM THANH TOÁN
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        List<CartItem> items = cartService.items(session);
        if (items == null || items.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        req.setAttribute("items", items);
        req.setAttribute("total", cartService.subtotal(session));
        req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
    }

    // XỬ LÝ ĐẶT HÀNG
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);

        // (Không bắt buộc đăng nhập để đơn giản)
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        List<CartItem> items = cartService.items(session);
        if (items == null || items.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        double total = cartService.subtotal(session);

        String hoTen  = trimOrNull(req.getParameter("fullName"));
        String sdt    = trimOrNull(req.getParameter("phone"));
        String email  = trimOrNull(req.getParameter("email"));
        String diaChi = trimOrNull(req.getParameter("address"));
        String pm     = trimOrNull(req.getParameter("paymentMethod"));

        if (hoTen == null || hoTen.isEmpty()) {
            req.setAttribute("error", "Vui lòng nhập Họ tên");
            req.setAttribute("items", items);
            req.setAttribute("total", total);
            req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
            return;
        }

        try {
            long maHd = orderDAO.checkout(null, hoTen, sdt, diaChi, email, pm, items);

            // clear giỏ
            cartService.clear(session);

            // redirect để chống F5 repost + giao cho servlet hiển thị đọc từ DB
            resp.sendRedirect(req.getContextPath() + "/checkout-success?maHd=" + maHd);

        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("items", items);
            req.setAttribute("total", total);
            req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
        }
    }

    private String trimOrNull(String s) {
        if (s == null) return null;
        String t = s.trim();
        return t.isEmpty() ? null : t;
    }
}
