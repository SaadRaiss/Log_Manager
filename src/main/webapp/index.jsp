<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>LogMaster • Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<div class="container">

    <div class="topbar">
        <div class="brand">
            <div class="logo"><span>LM</span></div>
            <div>
                <h1>LogMaster</h1>
                <p>Dashboard d'analyse de logs (MySQL • XAMPP • JDBC • Tomcat 10)</p>
            </div>
        </div>
        <div class="nav">
            <a class="btn primary" href="<c:url value='/'/>">Home</a>
            <a class="btn" href="<c:url value='/dashboard'/>">Dashboard</a>
            <a class="btn" href="<c:url value='/orders?action=list'/>">Orders</a>
            <a class="btn" href="<c:url value='/logs?action=list'/>">Logs</a>
        </div>
    </div>

    <div class="hero">
        <h2>Polyglot Persistence — version <b>MySQL only</b></h2>
        <p>Suivi des commandes + journalisation applicative + statistiques. Interface premium (glass UI), filtres logs, badges de statut, navigation rapide.</p>
        <div style="display:flex;gap:10px;flex-wrap:wrap;margin-top:16px">
            <a class="btn primary" href="<c:url value='/dashboard'/>">Ouvrir Dashboard</a>
            <a class="btn" href="<c:url value='/orders?action=list'/>">Voir Orders</a>
            <a class="btn" href="<c:url value='/logs?action=list'/>">Voir Logs</a>
        </div>
        <div class="small">Tip: si tu as encore des erreurs DB, vérifie XAMPP MySQL ON + nom DB + driver Maven.</div>
    </div>

</div>
</body>
</html>
