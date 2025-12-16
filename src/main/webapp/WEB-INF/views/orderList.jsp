<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Orders • LogMaster</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<div class="container">

    <div class="topbar">
        <div class="brand">
            <div class="logo"><span>LM</span></div>
            <div>
                <h1>Orders</h1>
                <p>Liste des commandes</p>
            </div>
        </div>
        <div class="nav">
            <a class="btn" href="<c:url value='/'/>">Home</a>
            <a class="btn" href="<c:url value='/dashboard'/>">Dashboard</a>
            <a class="btn primary" href="<c:url value='/orders?action=list'/>">Orders</a>
            <a class="btn" href="<c:url value='/logs?action=list'/>">Logs</a>
        </div>
    </div>

    <div class="hero">
        <h2>Créer une commande (demo)</h2>
        <p>Formulaire rapide : crée user si absent + order + log.</p>

        <form class="form" method="post" action="<c:url value='/orders'/>">
            <input type="hidden" name="action" value="create"/>

            <div class="field">
                <label>Nom</label>
                <input class="input" name="userName" required placeholder="Alice"/>
            </div>

            <div class="field">
                <label>Email</label>
                <input class="input" name="userEmail" required placeholder="alice@mail.com"/>
            </div>

            <div class="field">
                <label>Adresse</label>
                <input class="input" name="address" required placeholder="Casablanca..."/>
            </div>

            <div class="field">
                <label>Produit</label>
                <input class="input" name="productName" required placeholder="Laptop"/>
            </div>

            <div class="field">
                <label>Catégorie</label>
                <input class="input" name="category" placeholder="Tech"/>
            </div>

            <div class="field">
                <label>Prix</label>
                <input class="input" name="price" required value="1200.00"/>
            </div>

            <div class="field">
                <label>Qty</label>
                <input class="input" name="qty" required value="1"/>
            </div>

            <button class="btn primary" type="submit">Créer</button>
        </form>
    </div>

    <hr class="sep"/>

    <table class="table">
        <thead>
        <tr>
            <th>ID</th>
            <th>Date</th>
            <th>User</th>
            <th>Total</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="o" items="${orders}">
            <tr>
                <td>${o.id}</td>
                <td>${o.orderDate}</td>
                <td>${o.user.email}</td>
                <td>${o.totalAmount}</td>
                <td>
                    <c:choose>
                        <c:when test="${o.status == 'DELIVERED'}"><span class="badge ok">DELIVERED</span></c:when>
                        <c:when test="${o.status == 'CANCELLED'}"><span class="badge err">CANCELLED</span></c:when>
                        <c:when test="${o.status == 'PENDING'}"><span class="badge info">PENDING</span></c:when>
                        <c:otherwise><span class="badge warn">${o.status}</span></c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <a class="btn" href="<c:url value='/orders?action=detail&id=${o.id}'/>">Détails</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

</div>
</body>
</html>
