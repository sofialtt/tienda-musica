package com.example.tienda_musica.controlador;

import com.example.tienda_musica.servicio.AlbumServicio;
import com.example.tienda_musica.servicio.CompraServicio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/compras")
public class CompraControlador {

    @Autowired
    private CompraServicio compraServicio;

    @Autowired
    private AlbumServicio albumServicio;

    // Ver historial de compras
    @GetMapping
    public String listar(Model model) {
        model.addAttribute("compras", compraServicio.listarTodas());
        return "compras/lista";
    }

    // Mostrar formulario de nueva compra
    @GetMapping("/nueva")
    public String nueva(Model model) {
        model.addAttribute("albumes", albumServicio.listarTodos());
        return "compras/formulario";
    }

    // Procesar la compra
    @PostMapping("/realizar")
    public String realizar(
            @RequestParam String nombreCliente,
            @RequestParam int albumId,
            @RequestParam int cantidad,
            RedirectAttributes redirectAttrs) {

        String resultado = compraServicio.realizarCompra(nombreCliente, albumId, cantidad);

        if (resultado.startsWith("error")) {
            redirectAttrs.addFlashAttribute("error", resultado.replace("error: ", ""));
            return "redirect:/compras/nueva";
        }

        redirectAttrs.addFlashAttribute("mensaje", "¡Compra realizada exitosamente!");
        return "redirect:/compras";
    }
}