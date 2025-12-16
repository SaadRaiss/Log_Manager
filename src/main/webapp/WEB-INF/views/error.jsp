<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Erreur • LogMaster</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<div class="container">

    <div class="topbar">
        <div class="brand">
            <div class="logo"><span>LM</span></div>
            <div>
                <h1>Erreur</h1>
                <p>Une exception est survenue</p>
            </div>
        </div>
        <div class="nav">
            <a class="btn" href="<c:url value='/'/>">Home</a>
            <a class="btn" href="<c:url value='/dashboard'/>">Dashboard</a>
            <a class="btn" href="<c:url value='/orders?action=list'/>">Orders</a>
            <a class="btn" href="<c:url value='/logs?action=list'/>">Logs</a>
        </div>
    </div>

    <div class="hero">
        <h2>Message</h2>
        <p>${error}</p>

        <hr class="sep"/>

        <div class="small">Stacktrace (debug):</div>
        <pre class="card" style="white-space:pre-wrap; font-size:12px; line-height:1.45">${stack}</pre>
    </div>

</div>
</body>
</html>
