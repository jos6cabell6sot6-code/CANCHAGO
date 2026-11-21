package com.canchago.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class DniController {

    @GetMapping("/consultar-dni")
    public ResponseEntity<?> consultarDni(
            @RequestParam String dni) {

        // Aquí irá la conexión con la API del DNI

        return ResponseEntity.ok().build();
    }
}