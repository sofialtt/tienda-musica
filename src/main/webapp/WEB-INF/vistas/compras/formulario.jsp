<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Nueva Compra</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-4">
    <h2>Nueva Compra</h2>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <form action="/compras/realizar" method="post">
        <div class="mb-3">
            <label class="form-label">Nombre del Cliente</label>
            <input type="text" name="nombreCliente" class="form-control" required placeholder="Tu nombre">
        </div>
        <div class="mb-3">
            <label class="form-label">Álbum</label>
            <select name="albumId" class="form-select" required>
                <option value="">-- Selecciona un álbum --</option>
                <c:forEach var="album" items="${albumes}">
                    <option value="${album.id}">
                        ${album.titulo} - ${album.artista} ($${album.precio}) - Stock: ${album.stock}
                    </option>
                </c:forEach>
            </select>
        </div>
        <div class="mb-3">
            <label class="form-label">Cantidad</label>
            <input type="number" name="cantidad" class="form-control" required min="1" value="1">
        </div>
        <button type="submit" class="btn btn-success">Comprar</button>
        <a href="/compras" class="btn btn-secondary">Cancelar</a>
    </form>
</body>
</html>