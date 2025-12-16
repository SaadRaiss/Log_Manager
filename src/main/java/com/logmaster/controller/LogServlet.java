package com.logmaster.controller;

import com.logmaster.entity.LogEntry;
import com.logmaster.service.LogService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/logs")
public class LogServlet extends HttpServlet {

    private final LogService logService = new LogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null || action.isBlank()) action = "list";

        try {
            int limit = parseInt(req.getParameter("limit"), 50);

            if ("filter".equals(action)) {
                String level = req.getParameter("level");
                String service = req.getParameter("service");

                List<LogEntry> logs;
                if (level != null && !level.isBlank()) logs = logService.byLevel(level, limit);
                else if (service != null && !service.isBlank()) logs = logService.byService(service, limit);
                else logs = logService.recent(limit);

                req.setAttribute("logs", logs);
                req.getRequestDispatcher("/WEB-INF/views/logList.jsp").forward(req, resp);
                return;
            }

            req.setAttribute("logs", logService.recent(limit));
            req.getRequestDispatcher("/WEB-INF/views/logList.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Erreur logs: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(req, resp);
        }
    }

    private int parseInt(String s, int def) {
        try { return (s == null || s.isBlank()) ? def : Integer.parseInt(s); }
        catch (Exception e) { return def; }
    }
}
