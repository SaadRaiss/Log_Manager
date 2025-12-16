<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Dashboard • LogMaster</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<div class="wrap">

    <header class="topnav">
        <div class="brand">
            <div class="mark">LM</div>
            <div class="brandTxt">
                <div class="title">LogMaster</div>
                <div class="subtitle">Orders + Application Logs • MySQL (XAMPP) • Tomcat 10</div>
            </div>
        </div>
        <nav class="nav">
            <a class="navBtn" href="<c:url value='/'/>">Home</a>
            <a class="navBtn active" href="<c:url value='/dashboard'/>">Dashboard</a>
            <a class="navBtn" href="<c:url value='/orders?action=list'/>">Orders</a>
            <a class="navBtn" href="<c:url value='/logs?action=list'/>">Logs</a>
        </nav>
    </header>

    <section class="heroCard">
        <div>
            <h1>Dashboard</h1>
            <p>KPIs instantanés, status des commandes, santé applicative (WARNING/ERROR) + derniers logs.</p>
        </div>
        <div class="heroMeta">
            <div class="mini">
                <div class="miniLabel">Success rate</div>
                <div class="miniValue">${stats.successRate}%</div>
            </div>
            <div class="mini">
                <div class="miniLabel">Cancellation</div>
                <div class="miniValue">${stats.cancellationRate}%</div>
            </div>
        </div>
    </section>

    <section class="kpiGrid">
        <div class="kpiCard">
            <div class="kLabel">Total Orders</div>
            <div class="kValue">${stats.totalOrders}</div>
            <div class="kHint">Toutes les commandes</div>
        </div>

        <div class="kpiCard">
            <div class="kLabel">Pending</div>
            <div class="kValue">${stats.pendingOrders}</div>
            <div class="kHint">À confirmer</div>
        </div>

        <div class="kpiCard">
            <div class="kLabel">Confirmed</div>
            <div class="kValue">${stats.confirmedOrders}</div>
            <div class="kHint">Validées</div>
        </div>

        <div class="kpiCard">
            <div class="kLabel">Processing</div>
            <div class="kValue">${stats.processingOrders}</div>
            <div class="kHint">En préparation</div>
        </div>

        <div class="kpiCard">
            <div class="kLabel">Shipped</div>
            <div class="kValue">${stats.shippedOrders}</div>
            <div class="kHint">Expédiées</div>
        </div>

        <div class="kpiCard">
            <div class="kLabel">Delivered</div>
            <div class="kValue">${stats.deliveredOrders}</div>
            <div class="kHint">Livrées</div>
        </div>

        <div class="kpiCard danger">
            <div class="kLabel">Cancelled</div>
            <div class="kValue">${stats.cancelledOrders}</div>
            <div class="kHint">Annulées</div>
        </div>

        <div class="kpiCard warn">
            <div class="kLabel">Warnings</div>
            <div class="kValue">${stats.warningCount}</div>
            <div class="kHint">Logs WARNING</div>
        </div>

        <div class="kpiCard danger">
            <div class="kLabel">Errors</div>
            <div class="kValue">${stats.errorCount}</div>
            <div class="kHint">Logs ERROR</div>
        </div>
    </section>

    <section class="panel">
        <div class="panelHead">
            <h2>Recent logs</h2>
            <a class="chip" href="${pageContext.request.contextPath}/logs?action=list">Voir tout</a>
        </div>

        <table class="table">
            <thead>
            <tr>
                <th>Time</th>
                <th>Level</th>
                <th>Service</th>
                <th>Event</th>
                <th>Message</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="l" items="${stats.recentLogs}">
                <tr>
                    <td class="mono">${l.timestamp}</td>
                    <td>
                        <span class="badge ${l.level=='ERROR'?'err':(l.level=='WARNING'?'warn':'info')}">
                                ${l.level}
                        </span>
                    </td>
                    <td>${l.service}</td>
                    <td class="mono">${l.eventType}</td>
                    <td class="muted">${l.message}</td>
                </tr>
            </c:forEach>

            <c:if test="${empty stats.recentLogs}">
                <tr><td colspan="5" class="muted">Aucun log pour le moment.</td></tr>
            </c:if>
            </tbody>
        </table>
    </section>

</div>
</body>
</html>
