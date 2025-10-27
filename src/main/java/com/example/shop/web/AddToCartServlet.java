package com.example.shop.web;

import com.example.shop.service.CartService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "AddToCartServlet", urlPatterns = {"/cart/add"})
public class AddToCartServlet extends HttpServlet {
    private final CartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String id  = req.getParameter("id");
        int qty = 1;
        try { qty = Integer.parseInt(req.getParameter("qty")); } catch (Exception ignored) {}

        cartService.add(req.getSession(), id, qty);
        resp.sendRedirect(req.getHeader("Referer") != null ? req.getHeader("Referer")
                                                           : req.getContextPath() + "/cart");
    }
}
