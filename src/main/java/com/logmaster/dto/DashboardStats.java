package com.logmaster.dto;

import com.logmaster.entity.LogEntry;
import java.util.List;

public class DashboardStats {

    // Orders (MySQL)
    private long pendingOrders;
    private long confirmedOrders;
    private long processingOrders;
    private long shippedOrders;
    private long deliveredOrders;
    private long cancelledOrders;

    // Logs (MySQL)
    private long errorCount;
    private long warningCount;
    private List<LogEntry> recentLogs;

    public long getTotalOrders() {
        return pendingOrders + confirmedOrders + processingOrders + shippedOrders + deliveredOrders + cancelledOrders;
    }

    public double getSuccessRate() {
        long total = getTotalOrders();
        if (total == 0) return 0.0;
        return (double) deliveredOrders / total * 100.0;
    }

    public double getCancellationRate() {
        long total = getTotalOrders();
        if (total == 0) return 0.0;
        return (double) cancelledOrders / total * 100.0;
    }

    public long getPendingOrders() { return pendingOrders; }
    public void setPendingOrders(long v) { pendingOrders = v; }

    public long getConfirmedOrders() { return confirmedOrders; }
    public void setConfirmedOrders(long v) { confirmedOrders = v; }

    public long getProcessingOrders() { return processingOrders; }
    public void setProcessingOrders(long v) { processingOrders = v; }

    public long getShippedOrders() { return shippedOrders; }
    public void setShippedOrders(long v) { shippedOrders = v; }

    public long getDeliveredOrders() { return deliveredOrders; }
    public void setDeliveredOrders(long v) { deliveredOrders = v; }

    public long getCancelledOrders() { return cancelledOrders; }
    public void setCancelledOrders(long v) { cancelledOrders = v; }

    public long getErrorCount() { return errorCount; }
    public void setErrorCount(long errorCount) { this.errorCount = errorCount; }

    public long getWarningCount() { return warningCount; }
    public void setWarningCount(long warningCount) { this.warningCount = warningCount; }

    public List<LogEntry> getRecentLogs() { return recentLogs; }
    public void setRecentLogs(List<LogEntry> recentLogs) { this.recentLogs = recentLogs; }
}
