<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Formulario Álbum</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="container mt-4">
    <h2> ${album.id == 0 ? 'Nuevo Álbum' : 'Editar Álbum'}</h2>

    <form action="/albumes/guardar" method="post">
        <input type="hidden" name="id" value="${album.id}">

        <div class="mb-3">
            <label class="form-label">Título</label>
            <input type="text" name="titulo" value="${album.titulo}"
                   class="form-control" required
                   placeholder="Nombre del álbum">
        </div>
        <div class="mb-3">
            <label class="form-label">Artista</label>
            <input type="text" name="artista" value="${album.artista}"
                   class="form-control" required
                   placeholder="Nombre del artista">
        </div>
        <div class="mb-3">
            <label class="form-label">Género</label>
            <input type="text" name="genero" value="${album.genero}"
                   class="form-control" required
                   placeholder="Rock, Pop, Jazz...">
        </div>
        <div class="mb-3">
            <label class="form-label">Año</label>
            <input type="number" name="anio" value="${album.anio}"
                   class="form-control" required
                   min="1900" max="2026">
        </div>
        <div class="mb-3">
            <label class="form-label">Precio</label>
            <input type="number" name="precio" value="${album.precio}"
                   class="form-control" required
                   min="0" step="0.01"
                   title="El precio debe ser mayor a 0">
        </div>
        <div class="mb-3">
            <label class="form-label">Stock</label>
            <input type="number" name="stock" value="${album.stock}"
                   class="form-control" required
                   min="0"
                   title="El stock no puede ser negativo">
        </div>

        <button type="submit" class="btn btn-primary">Guardar</button>
        <a href="/albumes" class="btn btn-secondary">Cancelar</a>
    </form>

    <script>
        // Validación antes de enviar
        document.querySelector('form').addEventListener('submit', function(e) {
            const precio = parseFloat(document.querySelector('[name=precio]').value);
            const stock = parseInt(document.querySelector('[name=stock]').value);
            if (precio <= 0) {
                alert('El precio debe ser mayor a 0');
                e.preventDefault();
            }
            if (stock < 0) {
                alert('El stock no puede ser negativo');
                e.preventDefault();
            }
        });
    </script>
</body>
</html>