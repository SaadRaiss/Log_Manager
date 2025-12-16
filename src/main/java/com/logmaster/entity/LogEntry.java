package com.logmaster.entity;

import java.sql.Timestamp;

public class LogEntry {
    private Long id;
    private Timestamp timestamp; // maps to application_logs.ts
    private String level;
    private String eventType;
    private String service;
    private String message;

    public Long getId() { return id; }
    public Timestamp getTimestamp() { return timestamp; }
    public String getLevel() { return level; }
    public String getEventType() { return eventType; }
    public String getService() { return service; }
    public String getMessage() { return message; }

    public void setId(Long id) { this.id = id; }
    public void setTimestamp(Timestamp timestamp) { this.timestamp = timestamp; }
    public void setLevel(String level) { this.level = level; }
    public void setEventType(String eventType) { this.eventType = eventType; }
    public void setService(String service) { this.service = service; }
    public void setMessage(String message) { this.message = message; }
}
