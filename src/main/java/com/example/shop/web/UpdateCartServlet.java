package com.example.shop.web;

import com.example.shop.service.CartService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet(name = "UpdateCartServlet", urlPatterns = {"/cart/update"})
public class UpdateCartServlet extends HttpServlet {
    private final CartService cartService = new CartService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String[] ids  = req.getParameterValues("id");
        String[] qtys = req.getParameterValues("qty");

        Map<String, Integer> changes = new LinkedHashMap<>();
        if (ids != null && qtys != null) {
            int n = Math.min(ids.length, qtys.length);
            for (int i = 0; i < n; i++) {
                String id = ids[i];
                int q = 0;
                try { q = Integer.parseInt(qtys[i]); } catch (Exception ignored) {}
                changes.put(id, q);
            }
        }

        cartService.update(req.getSession(), changes);
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}
