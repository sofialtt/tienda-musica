package com.example.tienda_musica.servicio;

import com.example.tienda_musica.modelo.Album;
import com.example.tienda_musica.repositorio.AlbumRepositorio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class AlbumServicio {

    @Autowired
    private AlbumRepositorio repositorio;

    public List<Album> listarTodos() {
        return repositorio.findAll();
    }

    public Optional<Album> buscarPorId(int id) {
        return repositorio.findById(id);
    }

    public Album guardar(Album album) {
        return repositorio.save(album);
    }

    public void eliminar(int id) {
        repositorio.deleteById(id);
    }

    //esto es para el filtro, si esta vacio va a devolver todos los albumes, y si tiene texto si lo filtra
    public List<Album> buscar(String busqueda) {
        if (busqueda == null || busqueda.trim().isEmpty()) {
            return repositorio.findAll();
        }
        return repositorio.buscar(busqueda.trim());
    }
}