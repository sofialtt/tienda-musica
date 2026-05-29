package com.example.tienda_musica.repositorio;

import com.example.tienda_musica.modelo.Album;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface AlbumRepositorio extends JpaRepository<Album, Integer> {

    // Busca por título, artista o género (ignora mayúsculas/minúsculas)
    @Query("SELECT a FROM Album a WHERE " +
           "LOWER(a.titulo) LIKE LOWER(CONCAT('%', :busqueda, '%')) OR " +
           "LOWER(a.artista) LIKE LOWER(CONCAT('%', :busqueda, '%')) OR " +
           "LOWER(a.genero) LIKE LOWER(CONCAT('%', :busqueda, '%'))")
    List<Album> buscar(@Param("busqueda") String busqueda);
}