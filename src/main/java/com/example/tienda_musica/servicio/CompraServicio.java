package com.example.tienda_musica.servicio;

import com.example.tienda_musica.modelo.*;
import com.example.tienda_musica.repositorio.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class CompraServicio {

    @Autowired
    private CompraRepositorio compraRepositorio;

    @Autowired
    private AlbumRepositorio albumRepositorio;

    public List<Compra> listarTodas() {
        return compraRepositorio.findAll();
    }

    public String realizarCompra(String nombreCliente, int albumId, int cantidad) {
        // Validar que el álbum existe
        Album album = albumRepositorio.findById(albumId).orElse(null);
        if (album == null) return "error: Álbum no encontrado";

        // Validar stock suficiente
        if (album.getStock() < cantidad) {
            return "error: Stock insuficiente. Solo hay " + album.getStock() + " unidades disponibles";
        }

        // Validar cantidad positiva
        if (cantidad <= 0) return "error: La cantidad debe ser mayor a 0";

        // Calcular subtotal
        double subtotal = album.getPrecio() * cantidad;

        // Crear detalle
        DetalleCompra detalle = new DetalleCompra();
        detalle.setAlbum(album);
        detalle.setCantidad(cantidad);
        detalle.setSubtotal(subtotal);

        // Crear compra
        Compra compra = new Compra();
        compra.setNombreCliente(nombreCliente);
        compra.setTotal(subtotal);
        compra.setFecha(LocalDateTime.now());
        detalle.setCompra(compra);
        compra.setDetalles(List.of(detalle));

        // Guardar compra
        compraRepositorio.save(compra);

        // Actualizar stock del álbum
        album.setStock(album.getStock() - cantidad);
        albumRepositorio.save(album);

        return "ok";
    }
}