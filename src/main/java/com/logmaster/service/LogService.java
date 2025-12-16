package com.logmaster.service;

import com.logmaster.dao.LogDAO;
import com.logmaster.entity.LogEntry;

import java.util.List;

public class LogService {
    private final LogDAO logDAO = new LogDAO();

    public List<LogEntry> recent(int limit) throws Exception {
        return logDAO.getRecentLogs(limit);
    }

    public List<LogEntry> byLevel(String level, int limit) throws Exception {
        return logDAO.byLevel(level, limit);
    }

    public List<LogEntry> byService(String service, int limit) throws Exception {
        return logDAO.byService(service, limit);
    }
}
