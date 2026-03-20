package com.inmobiliaria.dao;

import com.inmobiliaria.model.Cita;
import com.inmobiliaria.util.DBManager;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CitaDAO {

    private static final String SELECT_BASE =
        "SELECT c.*, " +
        "u.nombre AS nom_cli, u.apellido AS ap_cli, u.email AS email_cli, " +
        "p.titulo AS tit_prop, p.ciudad AS ciu_prop " +
        "FROM citas c " +
        "JOIN usuarios u ON c.id_cliente = u.id " +
        "JOIN propiedades p ON c.id_propiedad = p.id ";

    public boolean insertar(Cita c) {
        String sql = "INSERT INTO citas (id_cliente, id_propiedad, fecha_cita, hora_cita, notas) VALUES (?,?,?,?,?)";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, c.getIdCliente());
            ps.setInt(2, c.getIdPropiedad());
            ps.setDate(3, Date.valueOf(c.getFechaCita()));
            ps.setTime(4, Time.valueOf(c.getHoraCita()));
            ps.setString(5, c.getNotas());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public List<Cita> listarPorCliente(int idCliente) {
        String sql = SELECT_BASE + "WHERE c.id_cliente = ? ORDER BY c.fecha_cita DESC";
        return ejecutarLista(sql, idCliente);
    }

    public List<Cita> listarPorInmobiliaria(int idInmobiliaria) {
        String sql = SELECT_BASE + "WHERE p.id_inmobiliaria = ? ORDER BY c.fecha_cita ASC";
        return ejecutarLista(sql, idInmobiliaria);
    }

    public List<Cita> listarTodas() {
        List<Cita> lista = new ArrayList<>();
        try (Connection con = DBManager.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(SELECT_BASE + "ORDER BY c.fecha_cita DESC")) {
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    public boolean actualizarEstado(int id, String estado) {
        String sql = "UPDATE citas SET estado = ? WHERE id = ?";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, estado);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public int contarPendientes() {
        String sql = "SELECT COUNT(*) FROM citas WHERE estado = 'pendiente'";
        try (Connection con = DBManager.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private List<Cita> ejecutarLista(String sql, int param) {
        List<Cita> lista = new ArrayList<>();
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, param);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    private Cita mapear(ResultSet rs) throws SQLException {
        Cita c = new Cita();
        c.setId(rs.getInt("id"));
        c.setIdCliente(rs.getInt("id_cliente"));
        c.setIdPropiedad(rs.getInt("id_propiedad"));
        Date d = rs.getDate("fecha_cita");
        if (d != null) c.setFechaCita(d.toLocalDate());
        Time t = rs.getTime("hora_cita");
        if (t != null) c.setHoraCita(t.toLocalTime());
        c.setEstado(rs.getString("estado"));
        c.setNotas(rs.getString("notas"));
        Timestamp ts = rs.getTimestamp("fecha_solicitud");
        if (ts != null) c.setFechaSolicitud(ts.toLocalDateTime());
        try {
            c.setNombreCliente(rs.getString("nom_cli") + " " + rs.getString("ap_cli"));
            c.setEmailCliente(rs.getString("email_cli"));
            c.setTitulopropiedad(rs.getString("tit_prop"));
            c.setCiudadPropiedad(rs.getString("ciu_prop"));
        } catch (SQLException ignored) {}
        return c;
    }
}
