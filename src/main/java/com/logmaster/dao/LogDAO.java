package com.logmaster.dao;

import com.logmaster.entity.LogEntry;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LogDAO {

    public void insert(String level, String eventType, String service, String message) throws SQLException {
        String sql = "INSERT INTO application_logs(level, event_type, service, message) VALUES(?,?,?,?)";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, level);
            ps.setString(2, eventType);
            ps.setString(3, service);
            ps.setString(4, message);
            ps.executeUpdate();
        }
    }

    public List<LogEntry> getRecentLogs(int limit) throws SQLException {
        String sql = "SELECT id, ts, level, event_type, service, message FROM application_logs ORDER BY ts DESC LIMIT ?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                List<LogEntry> out = new ArrayList<>();
                while (rs.next()) out.add(map(rs));
                return out;
            }
        }
    }

    public List<LogEntry> byLevel(String level, int limit) throws SQLException {
        String sql = "SELECT id, ts, level, event_type, service, message FROM application_logs WHERE level=? ORDER BY ts DESC LIMIT ?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, level);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                List<LogEntry> out = new ArrayList<>();
                while (rs.next()) out.add(map(rs));
                return out;
            }
        }
    }

    public List<LogEntry> byService(String service, int limit) throws SQLException {
        String sql = "SELECT id, ts, level, event_type, service, message FROM application_logs WHERE service=? ORDER BY ts DESC LIMIT ?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, service);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                List<LogEntry> out = new ArrayList<>();
                while (rs.next()) out.add(map(rs));
                return out;
            }
        }
    }

    public long countErrorLogs() throws SQLException {
        return countByLevel("ERROR");
    }

    public long countWarningLogs() throws SQLException {
        return countByLevel("WARNING");
    }

    private long countByLevel(String level) throws SQLException {
        String sql = "SELECT COUNT(*) FROM application_logs WHERE level=?";
        try (Connection c = DB.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, level);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getLong(1);
            }
        }
    }

    private LogEntry map(ResultSet rs) throws SQLException {
        LogEntry e = new LogEntry();
        e.setId(rs.getLong("id"));
        e.setTimestamp(rs.getTimestamp("ts"));
        e.setLevel(rs.getString("level"));
        e.setEventType(rs.getString("event_type"));
        e.setService(rs.getString("service"));
        e.setMessage(rs.getString("message"));
        return e;
    }
}
