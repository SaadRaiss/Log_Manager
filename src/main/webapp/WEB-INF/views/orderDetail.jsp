<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Order #${order.id} • LogMaster</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>
<div class="container">

    <div class="topbar">
        <div class="brand">
            <div class="logo"><span>LM</span></div>
            <div>
                <h1>Order #${order.id}</h1>
                <p>Détails + actions</p>
            </div>
        </div>
        <div class="nav">
            <a class="btn" href="<c:url value='/orders?action=list'/>">← Back</a>
            <a class="btn" href="<c:url value='/dashboard'/>">Dashboard</a>
            <a class="btn" href="<c:url value='/logs?action=list'/>">Logs</a>
        </div>
    </div>

    <div class="grid">
        <div class="card" style="grid-column: span 6;">
            <h3>User</h3>
            <div class="kpi" style="font-size:20px">${order.user.name}</div>
            <div class="sub">${order.user.email}</div>
        </div>

        <div class="card" style="grid-column: span 6;">
            <h3>Status</h3>
            <div class="kpi" style="font-size:22px">${order.status}</div>
            <div class="sub">${order.orderDate}</div>
        </div>

        <div class="card" style="grid-column: span 6;">
            <h3>Total</h3>
            <div class="kpi">${order.totalAmount}</div>
            <div class="sub">Montant</div>
        </div>

        <div class="card" style="grid-column: span 6;">
            <h3>Shipping address</h3>
            <div class="sub" style="font-size:14px">${order.shippingAddress}</div>
        </div>
    </div>

    <hr class="sep"/>

    <div class="hero">
        <h2>Actions</h2>

        <form class="form" method="post" action="<c:url value='/orders'/>">
            <input type="hidden" name="action" value="updateStatus"/>
            <input type="hidden" name="id" value="${order.id}"/>

            <div class="field">
                <label>New status</label>
                <select name="status">
                    <option>PENDING</option>
                    <option>CONFIRMED</option>
                    <option>PROCESSING</option>
                    <option>SHIPPED</option>
                    <option>DELIVERED</option>
                    <option>CANCELLED</option>
                </select>
            </div>

            <button class="btn primary" type="submit">Update</button>
        </form>

        <form class="form" method="post" action="<c:url value='/orders'/>">
            <input type="hidden" name="action" value="cancel"/>
            <input type="hidden" name="id" value="${order.id}"/>

            <div class="field">
                <label>Reason</label>
                <input class="input" name="reason" placeholder="Client changed mind..."/>
            </div>

            <button class="btn" type="submit">Cancel</button>
        </form>

        <form class="form" method="post" action="<c:url value='/orders'/>"
              onsubmit="return confirm('Delete order #${order.id}?');">
            <input type="hidden" name="action" value="delete"/>
            <input type="hidden" name="id" value="${order.id}"/>
            <button class="btn" type="submit">Delete</button>
        </form>

    </div>

</div>
</body>
</html>
