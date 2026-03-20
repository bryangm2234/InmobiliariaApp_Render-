package com.inmobiliaria.model;

import java.time.LocalDateTime;

public class Documento {
    private int id;
    private int idCliente;
    private int idPropiedad;
    private String tipoOperacion;  // compra | arriendo
    private String nombreArchivo;
    private String archivoUrl;
    private String estado;         // pendiente | aprobado | rechazado
    private String comentario;
    private LocalDateTime fechaEnvio;

    // JOIN fields
    private String nombreCliente;
    private String tituloPropiedad;

    public Documento() {}

    public String getEstadoBadgeClass() {
        return switch (estado) {
            case "aprobado"  -> "badge-success";
            case "rechazado" -> "badge-danger";
            default          -> "badge-warning";
        };
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getIdCliente() { return idCliente; }
    public void setIdCliente(int idCliente) { this.idCliente = idCliente; }

    public int getIdPropiedad() { return idPropiedad; }
    public void setIdPropiedad(int idPropiedad) { this.idPropiedad = idPropiedad; }

    public String getTipoOperacion() { return tipoOperacion; }
    public void setTipoOperacion(String tipoOperacion) { this.tipoOperacion = tipoOperacion; }

    public String getNombreArchivo() { return nombreArchivo; }
    public void setNombreArchivo(String nombreArchivo) { this.nombreArchivo = nombreArchivo; }

    public String getArchivoUrl() { return archivoUrl; }
    public void setArchivoUrl(String archivoUrl) { this.archivoUrl = archivoUrl; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getComentario() { return comentario; }
    public void setComentario(String comentario) { this.comentario = comentario; }

    public LocalDateTime getFechaEnvio() { return fechaEnvio; }
    public void setFechaEnvio(LocalDateTime fechaEnvio) { this.fechaEnvio = fechaEnvio; }

    public String getNombreCliente() { return nombreCliente; }
    public void setNombreCliente(String nombreCliente) { this.nombreCliente = nombreCliente; }

    public String getTituloPropiedad() { return tituloPropiedad; }
    public void setTituloPropiedad(String tituloPropiedad) { this.tituloPropiedad = tituloPropiedad; }
}
