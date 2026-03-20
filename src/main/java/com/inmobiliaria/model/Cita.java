package com.inmobiliaria.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

public class Cita {
    private int id;
    private int idCliente;
    private int idPropiedad;
    private LocalDate fechaCita;
    private LocalTime horaCita;
    private String estado;
    private String notas;
    private LocalDateTime fechaSolicitud;
    private String nombreCliente;
    private String emailCliente;
    private String titulopropiedad;
    private String ciudadPropiedad;

    public Cita() {}

    public String getEstadoBadgeClass() {
        if ("aprobada".equals(estado))   return "badge-success";
        if ("rechazada".equals(estado))  return "badge-danger";
        if ("completada".equals(estado)) return "badge-secondary";
        return "badge-warning";
    }

    public String getEstadoLabel() {
        if ("aprobada".equals(estado))   return "Aprobada";
        if ("rechazada".equals(estado))  return "Rechazada";
        if ("completada".equals(estado)) return "Completada";
        return "Pendiente";
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdCliente() { return idCliente; }
    public void setIdCliente(int idCliente) { this.idCliente = idCliente; }
    public int getIdPropiedad() { return idPropiedad; }
    public void setIdPropiedad(int idPropiedad) { this.idPropiedad = idPropiedad; }
    public LocalDate getFechaCita() { return fechaCita; }
    public void setFechaCita(LocalDate fechaCita) { this.fechaCita = fechaCita; }
    public LocalTime getHoraCita() { return horaCita; }
    public void setHoraCita(LocalTime horaCita) { this.horaCita = horaCita; }
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
    public String getNotas() { return notas; }
    public void setNotas(String notas) { this.notas = notas; }
    public LocalDateTime getFechaSolicitud() { return fechaSolicitud; }
    public void setFechaSolicitud(LocalDateTime f) { this.fechaSolicitud = f; }
    public String getNombreCliente() { return nombreCliente; }
    public void setNombreCliente(String nombreCliente) { this.nombreCliente = nombreCliente; }
    public String getEmailCliente() { return emailCliente; }
    public void setEmailCliente(String emailCliente) { this.emailCliente = emailCliente; }
    public String getTitulopropiedad() { return titulopropiedad; }
    public void setTitulopropiedad(String titulopropiedad) { this.titulopropiedad = titulopropiedad; }
    public String getCiudadPropiedad() { return ciudadPropiedad; }
    public void setCiudadPropiedad(String ciudadPropiedad) { this.ciudadPropiedad = ciudadPropiedad; }
}
