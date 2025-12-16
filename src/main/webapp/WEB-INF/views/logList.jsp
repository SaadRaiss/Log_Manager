<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Logs • LogMaster</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<div class="container">

    <div class="topbar">
        <div class="brand">
            <div class="logo"><span>LM</span></div>
            <div>
                <h1>Logs</h1>
                <p>Filtrage par level / service</p>
            </div>
        </div>
        <div class="nav">
            <a class="btn" href="<c:url value='/'/>">Home</a>
            <a class="btn" href="<c:url value='/dashboard'/>">Dashboard</a>
            <a class="btn" href="<c:url value='/orders?action=list'/>">Orders</a>
            <a class="btn primary" href="<c:url value='/logs?action=list'/>">Logs</a>
        </div>
    </div>

    <div class="hero">
        <h2>Application logs</h2>
        <p>Filtre : level=ERROR/WARNING/INFO ou par service (ex: order-service).</p>

        <form class="form" method="get" action="<c:url value='/logs'/>">
            <input type="hidden" name="action" value="filter"/>

            <div class="field">
                <label>Level</label>
                <input class="input" name="level" placeholder="INFO / WARNING / ERROR"/>
            </div>

            <div class="field">
                <label>Service</label>
                <input class="input" name="service" placeholder="order-service"/>
            </div>

            <div class="field">
                <label>Limit</label>
                <input class="input" name="limit" value="50"/>
            </div>

            <button class="btn primary" type="submit">Filtrer</button>
            <a class="btn" href="<c:url value='/logs?action=list'/>">Reset</a>
        </form>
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
        <c:forEach var="l" items="${logs}">
            <tr>
                <td>${l.timestamp}</td>
                <td>
                    <c:choose>
                        <c:when test="${l.level == 'ERROR'}"><span class="badge err">ERROR</span></c:when>
                        <c:when test="${l.level == 'WARNING'}"><span class="badge warn">WARNING</span></c:when>
                        <c:otherwise><span class="badge info">INFO</span></c:otherwise>
                    </c:choose>
                </td>
                <td>${l.service}</td>
                <td>${l.eventType}</td>
                <td>${l.message}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

</div>
</body>
</html>
