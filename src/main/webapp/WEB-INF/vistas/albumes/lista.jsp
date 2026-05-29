<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Álbumes</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-4">
    <h2>Tienda de Música - Álbumes</h2>

    <%-- Barra de búsqueda --%>
    <form action="/albumes/buscar" method="get" class="d-flex gap-2 mb-3">
        <input type="text" name="busqueda" value="${busqueda}"
               class="form-control" placeholder="Buscar por título, artista o género...">
        <button type="submit" class="btn btn-primary">Buscar</button>
        <a href="/albumes" class="btn btn-outline-secondary">Limpiar</a>
    </form>

    <%-- Mensaje si no hay resultados --%>
    <c:if test="${not empty busqueda}">
        <p class="text-muted">Resultados para: <strong>${busqueda}</strong></p>
    </c:if>

    <a href="/albumes/nuevo" class="btn btn-success mb-3">+ Nuevo Álbum</a>
    <a href="/compras" class="btn btn-primary mb-3">🛒 Ver Compras</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Título</th>
                <th>Artista</th>
                <th>Género</th>
                <th>Año</th>
                <th>Precio</th>
                <th>Stock</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="album" items="${albumes}">
                <tr>
                    <td>${album.id}</td>
                    <td>${album.titulo}</td>
                    <td>${album.artista}</td>
                    <td>${album.genero}</td>
                    <td>${album.anio}</td>
                    <td>$${album.precio}</td>
                    <td>${album.stock}</td>
                    <td>
                        <a href="/albumes/editar/${album.id}" class="btn btn-warning btn-sm">Editar</a>
                        <a href="/albumes/eliminar/${album.id}" class="btn btn-danger btn-sm"
                           onclick="return confirm('¿Seguro que deseas eliminar este álbum?')">Eliminar</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>