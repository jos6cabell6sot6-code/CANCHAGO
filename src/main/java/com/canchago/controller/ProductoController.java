package com.canchago.controller;

import com.canchago.model.Producto;
import com.canchago.service.ProductoService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/productos")
public class ProductoController {

    private final ProductoService productoService;

    public ProductoController(ProductoService productoService) {
        this.productoService = productoService;
    }

    @GetMapping
    public String listarProductos(Model model) {
        model.addAttribute("productos", productoService.listarTodos());
        return "admin/productos";
    }

    @PostMapping("/guardar")
    public String guardarProducto(@ModelAttribute Producto producto, RedirectAttributes redirectAttributes) {
        try {
            if (producto.getId() != null) {
                // Si ya existe, preservamos algunos datos si es necesario o simplemente lo actualizamos
                Producto existente = productoService.buscarPorId(producto.getId()).orElse(producto);
                existente.setNombre(producto.getNombre());
                existente.setPrecio(producto.getPrecio());
                existente.setStock(producto.getStock());
                existente.setCategoria(producto.getCategoria());
                productoService.guardar(existente);
            } else {
                productoService.guardar(producto);
            }
            redirectAttributes.addFlashAttribute("success", "Producto guardado correctamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error al guardar el producto");
        }
        return "redirect:/admin/productos";
    }

    @GetMapping("/desactivar/{id}")
    public String desactivarProducto(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        // En lugar de eliminar físicamente, lo desactivamos
        productoService.buscarPorId(id).ifPresent(p -> {
            p.setEstado(!p.getEstado()); // Toggle de estado
            productoService.guardar(p);
        });
        redirectAttributes.addFlashAttribute("success", "Estado del producto actualizado");
        return "redirect:/admin/productos";
    }
}
