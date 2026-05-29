<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Historial de Compras</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-4">
    <h2>Historial de Compras</h2>

    <c:if test="${not empty mensaje}">
        <div class="alert alert-success">${mensaje}</div>
    </c:if>

    <a href="/compras/nueva" class="btn btn-success mb-3">+ Nueva Compra</a>
    <a href="/albumes" class="btn btn-secondary mb-3">Ver Álbumes</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Cliente</th>
                <th>Total</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="compra" items="${compras}">
                <tr>
                    <td>${compra.id}</td>
                    <td>${compra.nombreCliente}</td>
                    <td>$${compra.total}</td>
                    <td>${compra.fecha}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>