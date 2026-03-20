package com.inmobiliaria.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Propiedad {
    private int id;
    private String titulo;
    private String descripcion;
    private String tipo;
    private String operacion;
    private BigDecimal precio;
    private String direccion;
    private String ciudad;
    private String barrio;
    private BigDecimal areaM2;
    private int habitaciones;
    private int banos;
    private boolean parqueadero;
    private String fotoUrl;
    private boolean disponible;
    private boolean destacada;
    private int idInmobiliaria;
    private String nombreInmobiliaria;
    private LocalDateTime fechaPublicacion;

    public Propiedad() {}

    public String getPrecioFormateado() {
        if (precio == null) return "$0";
        return "$ " + String.format("%,.0f", precio);
    }

    public String getTipoLabel() {
        if ("casa".equals(tipo))        return "Casa";
        if ("apartamento".equals(tipo)) return "Apartamento";
        if ("terreno".equals(tipo))     return "Terreno";
        if ("local".equals(tipo))       return "Local Comercial";
        if ("finca".equals(tipo))       return "Finca";
        return tipo != null ? tipo : "";
    }

    public String getOperacionLabel() {
        return "venta".equals(operacion) ? "En Venta" : "En Arriendo";
    }

    public String getOperacionBadgeClass() {
        return "venta".equals(operacion) ? "badge-venta" : "badge-arriendo";
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
    public String getOperacion() { return operacion; }
    public void setOperacion(String operacion) { this.operacion = operacion; }
    public BigDecimal getPrecio() { return precio; }
    public void setPrecio(BigDecimal precio) { this.precio = precio; }
    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }
    public String getCiudad() { return ciudad; }
    public void setCiudad(String ciudad) { this.ciudad = ciudad; }
    public String getBarrio() { return barrio; }
    public void setBarrio(String barrio) { this.barrio = barrio; }
    public BigDecimal getAreaM2() { return areaM2; }
    public void setAreaM2(BigDecimal areaM2) { this.areaM2 = areaM2; }
    public int getHabitaciones() { return habitaciones; }
    public void setHabitaciones(int habitaciones) { this.habitaciones = habitaciones; }
    public int getBanos() { return banos; }
    public void setBanos(int banos) { this.banos = banos; }
    public boolean isParqueadero() { return parqueadero; }
    public void setParqueadero(boolean parqueadero) { this.parqueadero = parqueadero; }
    public String getFotoUrl() { return fotoUrl; }
    public void setFotoUrl(String fotoUrl) { this.fotoUrl = fotoUrl; }
    public boolean isDisponible() { return disponible; }
    public void setDisponible(boolean disponible) { this.disponible = disponible; }
    public boolean isDestacada() { return destacada; }
    public void setDestacada(boolean destacada) { this.destacada = destacada; }
    public int getIdInmobiliaria() { return idInmobiliaria; }
    public void setIdInmobiliaria(int idInmobiliaria) { this.idInmobiliaria = idInmobiliaria; }
    public String getNombreInmobiliaria() { return nombreInmobiliaria; }
    public void setNombreInmobiliaria(String n) { this.nombreInmobiliaria = n; }
    public LocalDateTime getFechaPublicacion() { return fechaPublicacion; }
    public void setFechaPublicacion(LocalDateTime f) { this.fechaPublicacion = f; }
}
