package com.logmaster.controller;

import com.logmaster.entity.Order;
import com.logmaster.entity.OrderStatus;
import com.logmaster.service.OrderService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/orders")
public class OrderServlet extends HttpServlet {

    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null || action.isBlank()) action = "list";

        try {
            if ("detail".equals(action)) {
                long id = Long.parseLong(req.getParameter("id"));
                Order order = orderService.findById(id);
                if (order == null) throw new IllegalArgumentException("Order not found");
                req.setAttribute("order", order);
                req.getRequestDispatcher("/WEB-INF/views/orderDetail.jsp").forward(req, resp);
                return;
            }

            List<Order> orders = orderService.listAll();
            req.setAttribute("orders", orders);
            req.getRequestDispatcher("/WEB-INF/views/orderList.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Erreur orders: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null || action.isBlank()) action = "create";

        try {
            switch (action) {
                case "create":
                    String userName = req.getParameter("userName");
                    String userEmail = req.getParameter("userEmail");
                    String address = req.getParameter("address");

                    String productName = req.getParameter("productName");
                    String category = req.getParameter("category");
                    BigDecimal price = new BigDecimal(req.getParameter("price"));
                    int qty = Integer.parseInt(req.getParameter("qty"));

                    orderService.createSimpleOrder(userName, userEmail, address, productName, category, price, qty);
                    resp.sendRedirect(req.getContextPath() + "/orders?action=list");
                    break;
                case "updateStatus":
                    long id = Long.parseLong(req.getParameter("id"));
                    OrderStatus st = OrderStatus.valueOf(req.getParameter("status"));
                    orderService.updateStatus(id, st);
                    resp.sendRedirect(req.getContextPath() + "/orders?action=detail&id=" + id);
                    break;
                case "cancel":
                    long idCancel = Long.parseLong(req.getParameter("id"));
                    String reason = req.getParameter("reason");
                    orderService.cancel(idCancel, reason == null ? "No reason" : reason);
                    resp.sendRedirect(req.getContextPath() + "/orders?action=detail&id=" + idCancel);
                    break;
                case "delete":
                    long idDelete = Long.parseLong(req.getParameter("id"));
                    orderService.delete(idDelete);
                    resp.sendRedirect(req.getContextPath() + "/orders?action=list");
                    break;
                default:
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                    break;
            }
        } catch (Exception e) {
            req.setAttribute("error", "Erreur POST orders: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }
}
