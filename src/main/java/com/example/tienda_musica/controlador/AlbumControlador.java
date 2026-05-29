package com.example.tienda_musica.controlador;

import com.example.tienda_musica.modelo.Album;
import com.example.tienda_musica.servicio.AlbumServicio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/albumes")
public class AlbumControlador {

    @Autowired
    private AlbumServicio servicio;

    // Listar todos los álbumes
    @GetMapping
    public String listar(Model model) {
        model.addAttribute("albumes", servicio.listarTodos());
        return "albumes/lista";
    }

    // Mostrar formulario para nuevo álbum
    @GetMapping("/nuevo")
    public String nuevo(Model model) {
        model.addAttribute("album", new Album());
        return "albumes/formulario";
    }

    // Mostrar formulario para editar álbum
    @GetMapping("/editar/{id}")
    public String editar(@PathVariable int id, Model model) {
        servicio.buscarPorId(id).ifPresent(a -> model.addAttribute("album", a));
        return "albumes/formulario";
    }

    // Guardar álbum (crear o editar)
    @PostMapping("/guardar")
    public String guardar(@ModelAttribute Album album) {
        servicio.guardar(album);
        return "redirect:/albumes";
    }

    // Eliminar álbum
    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable int id) {
        servicio.eliminar(id);
        return "redirect:/albumes";
    }

    // Buscar álbumes por filtro, aca se reutiliza la misma vista de lista.jsp solo que ahora lo pasa filtrado
    @GetMapping("/buscar")
    public String buscar(@RequestParam(required = false) String busqueda, Model model) {
        model.addAttribute("albumes", servicio.buscar(busqueda));
        model.addAttribute("busqueda", busqueda);
        return "albumes/lista";
    }
}