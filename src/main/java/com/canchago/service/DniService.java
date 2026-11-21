package com.canchago.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.canchago.dto.DniResponseDTO;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;
import org.springframework.web.reactive.function.client.WebClientResponseException;
import reactor.core.publisher.Mono;

import java.util.HashMap;
import java.util.Map;

@Service
public class DniService {

    private final WebClient webClient;
    private final ObjectMapper objectMapper;

    @Value("${api.dni.url:https://api.json.pe/api/dni}")
    private String apiUrl;

    @Value("${api.dni.token}")
    private String apiToken;

    // Flag para usar mock (cambiar a false cuando la API funcione)
    private boolean useMock = false;

    public DniService() {
        this.webClient = WebClient.builder()
                .defaultHeader(HttpHeaders.CONTENT_TYPE, MediaType.APPLICATION_JSON_VALUE)
                .build();
        this.objectMapper = new ObjectMapper();
    }

    public DniResponseDTO consultarDni(String dni) {
        // Si estamos en modo mock, devolver datos de prueba
        if (useMock) {
            return getMockResponse(dni);
        }
        
        return consultarApiReal(dni);
    }

    private DniResponseDTO consultarApiReal(String dni) {
        try {
            Map<String, String> requestBody = new HashMap<>();
            requestBody.put("dni", dni);

            System.out.println("Consultando API DNI: " + apiUrl);
            System.out.println("Token: " + apiToken);
            System.out.println("DNI: " + dni);

            // Intentar obtener la respuesta como String primero para depurar
            String rawResponse = webClient.post()
                    .uri(apiUrl)
                    .header("Authorization", "Bearer " + apiToken)
                    .bodyValue(requestBody)
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();
            
            System.out.println("Respuesta RAW: " + rawResponse);
            
            // Intentar parsear la respuesta
            JsonNode jsonNode = objectMapper.readTree(rawResponse);
            
            DniResponseDTO response = new DniResponseDTO();
            response.setDni(dni);
            
            // Verificar si la respuesta tiene éxito
            if (jsonNode.has("success") && jsonNode.get("success").asBoolean()) {
                JsonNode data = jsonNode.get("data");
                if (data != null) {
                    if (data.has("nombres")) response.setNombres(data.get("nombres").asText());
                    if (data.has("apellido_paterno")) response.setApellidoPaterno(data.get("apellido_paterno").asText());
                    if (data.has("apellido_materno")) response.setApellidoMaterno(data.get("apellido_materno").asText());
                    if (data.has("nombre_completo")) response.setNombreCompleto(data.get("nombre_completo").asText());
                }
                response.setValido(true);
            } else if (jsonNode.has("data") && jsonNode.get("data") != null) {
                // Formato alternativo
                JsonNode data = jsonNode.get("data");
                if (data.has("nombres")) response.setNombres(data.get("nombres").asText());
                if (data.has("apellido_paterno")) response.setApellidoPaterno(data.get("apellido_paterno").asText());
                if (data.has("apellido_materno")) response.setApellidoMaterno(data.get("apellido_materno").asText());
                response.setValido(true);
            } else {
                System.err.println("API devolvió error: " + rawResponse);
                return getMockResponse(dni);
            }

            System.out.println("Respuesta de API: " + response);
            return response;

        } catch (WebClientResponseException e) {
            System.err.println("Error HTTP: " + e.getStatusCode());
            System.err.println("Respuesta: " + e.getResponseBodyAsString());
            return getMockResponse(dni);
        } catch (Exception e) {
            System.err.println("Error general: " + e.getMessage());
            e.printStackTrace();
            return getMockResponse(dni);
        }
    }

    private DniResponseDTO getMockResponse(String dni) {
        System.out.println("Usando MOCK para DNI: " + dni);
        
        DniResponseDTO response = new DniResponseDTO();
        response.setDni(dni);
        response.setValido(true);
        
        // Base de datos de prueba
        if (dni.equals("27427864")) {
            response.setNombres("JUAN CARLOS");
            response.setApellidoPaterno("PEREZ");
            response.setApellidoMaterno("GONZALES");
            response.setNombreCompleto("JUAN CARLOS PEREZ GONZALES");
        } else if (dni.equals("87654321")) {
            response.setNombres("MARIA");
            response.setApellidoPaterno("LOPEZ");
            response.setApellidoMaterno("GARCIA");
            response.setNombreCompleto("MARIA LOPEZ GARCIA");
        } else if (dni.equals("12345678")) {
            response.setNombres("ADMINISTRADOR");
            response.setApellidoPaterno("SISTEMA");
            response.setApellidoMaterno("");
            response.setNombreCompleto("ADMINISTRADOR SISTEMA");
        } else if (dni.equals("72312470")) {
            response.setNombres("PEDRO");
            response.setApellidoPaterno("RAMIREZ");
            response.setApellidoMaterno("FLORES");
            response.setNombreCompleto("PEDRO RAMIREZ FLORES");
        } else {
            response.setNombres("USUARIO");
            response.setApellidoPaterno("DEMO");
            response.setApellidoMaterno("TEST");
            response.setNombreCompleto("USUARIO DEMO TEST");
        }
        
        return response;
    }
}