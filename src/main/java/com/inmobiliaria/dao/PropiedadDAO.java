package com.inmobiliaria.dao;

import com.inmobiliaria.model.Propiedad;
import com.inmobiliaria.util.DBManager;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PropiedadDAO {

    private static final String SELECT_BASE =
        "SELECT p.*, u.nombre AS nom_inm, u.apellido AS ap_inm " +
        "FROM propiedades p " +
        "JOIN usuarios u ON p.id_inmobiliaria = u.id ";

    // ─── LISTAR TODAS DISPONIBLES ────────────────────────────
    public List<Propiedad> listarDisponibles() {
        return ejecutarLista(SELECT_BASE + "WHERE p.disponible = 1 ORDER BY p.destacada DESC, p.fecha_publicacion DESC");
    }

    // ─── LISTAR POR INMOBILIARIA ─────────────────────────────
    public List<Propiedad> listarPorInmobiliaria(int idInmobiliaria) {
        String sql = SELECT_BASE + "WHERE p.id_inmobiliaria = ? ORDER BY p.fecha_publicacion DESC";
        List<Propiedad> lista = new ArrayList<>();
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idInmobiliaria);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ─── BUSCAR CON FILTROS ──────────────────────────────────
    public List<Propiedad> buscar(String tipo, String operacion, String ciudad,
                                   Double precioMin, Double precioMax) {
        StringBuilder sb = new StringBuilder(SELECT_BASE + "WHERE p.disponible = 1");
        List<Object> params = new ArrayList<>();

        if (tipo != null && !tipo.isEmpty()) {
            sb.append(" AND p.tipo = ?"); params.add(tipo);
        }
        if (operacion != null && !operacion.isEmpty()) {
            sb.append(" AND p.operacion = ?"); params.add(operacion);
        }
        if (ciudad != null && !ciudad.isEmpty()) {
            sb.append(" AND p.ciudad LIKE ?"); params.add("%" + ciudad + "%");
        }
        if (precioMin != null) {
            sb.append(" AND p.precio >= ?"); params.add(precioMin);
        }
        if (precioMax != null) {
            sb.append(" AND p.precio <= ?"); params.add(precioMax);
        }
        sb.append(" ORDER BY p.destacada DESC, p.fecha_publicacion DESC");

        List<Propiedad> lista = new ArrayList<>();
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sb.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    // ─── BUSCAR POR ID ───────────────────────────────────────
    public Propiedad buscarPorId(int id) {
        String sql = SELECT_BASE + "WHERE p.id = ?";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapear(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    // ─── INSERTAR ────────────────────────────────────────────
    public boolean insertar(Propiedad p) {
        String sql = "INSERT INTO propiedades (titulo, descripcion, tipo, operacion, precio, " +
                     "direccion, ciudad, barrio, area_m2, habitaciones, banos, parqueadero, " +
                     "foto_url, disponible, destacada, id_inmobiliaria) " +
                     "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getTitulo());
            ps.setString(2, p.getDescripcion());
            ps.setString(3, p.getTipo());
            ps.setString(4, p.getOperacion());
            ps.setBigDecimal(5, p.getPrecio());
            ps.setString(6, p.getDireccion());
            ps.setString(7, p.getCiudad());
            ps.setString(8, p.getBarrio());
            ps.setBigDecimal(9, p.getAreaM2());
            ps.setInt(10, p.getHabitaciones());
            ps.setInt(11, p.getBanos());
            ps.setBoolean(12, p.isParqueadero());
            ps.setString(13, p.getFotoUrl());
            ps.setBoolean(14, p.isDisponible());
            ps.setBoolean(15, p.isDestacada());
            ps.setInt(16, p.getIdInmobiliaria());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // ─── ACTUALIZAR ──────────────────────────────────────────
    public boolean actualizar(Propiedad p) {
        String sql = "UPDATE propiedades SET titulo=?, descripcion=?, tipo=?, operacion=?, " +
                     "precio=?, direccion=?, ciudad=?, barrio=?, area_m2=?, habitaciones=?, " +
                     "banos=?, parqueadero=?, foto_url=?, disponible=?, destacada=? WHERE id=?";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getTitulo());
            ps.setString(2, p.getDescripcion());
            ps.setString(3, p.getTipo());
            ps.setString(4, p.getOperacion());
            ps.setBigDecimal(5, p.getPrecio());
            ps.setString(6, p.getDireccion());
            ps.setString(7, p.getCiudad());
            ps.setString(8, p.getBarrio());
            ps.setBigDecimal(9, p.getAreaM2());
            ps.setInt(10, p.getHabitaciones());
            ps.setInt(11, p.getBanos());
            ps.setBoolean(12, p.isParqueadero());
            ps.setString(13, p.getFotoUrl());
            ps.setBoolean(14, p.isDisponible());
            ps.setBoolean(15, p.isDestacada());
            ps.setInt(16, p.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // ─── ELIMINAR ────────────────────────────────────────────
    public boolean eliminar(int id) {
        String sql = "DELETE FROM propiedades WHERE id = ?";
        try (Connection con = DBManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // ─── CONTAR ──────────────────────────────────────────────
    public int contarDisponibles() {
        String sql = "SELECT COUNT(*) FROM propiedades WHERE disponible = 1";
        try (Connection con = DBManager.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // ─── HELPER ──────────────────────────────────────────────
    private List<Propiedad> ejecutarLista(String sql) {
        List<Propiedad> lista = new ArrayList<>();
        try (Connection con = DBManager.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) lista.add(mapear(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return lista;
    }

    private Propiedad mapear(ResultSet rs) throws SQLException {
        Propiedad p = new Propiedad();
        p.setId(rs.getInt("id"));
        p.setTitulo(rs.getString("titulo"));
        p.setDescripcion(rs.getString("descripcion"));
        p.setTipo(rs.getString("tipo"));
        p.setOperacion(rs.getString("operacion"));
        p.setPrecio(rs.getBigDecimal("precio"));
        p.setDireccion(rs.getString("direccion"));
        p.setCiudad(rs.getString("ciudad"));
        p.setBarrio(rs.getString("barrio"));
        p.setAreaM2(rs.getBigDecimal("area_m2"));
        p.setHabitaciones(rs.getInt("habitaciones"));
        p.setBanos(rs.getInt("banos"));
        p.setParqueadero(rs.getBoolean("parqueadero"));
        p.setFotoUrl(rs.getString("foto_url"));
        p.setDisponible(rs.getBoolean("disponible"));
        p.setDestacada(rs.getBoolean("destacada"));
        p.setIdInmobiliaria(rs.getInt("id_inmobiliaria"));
        try {
            p.setNombreInmobiliaria(rs.getString("nom_inm") + " " + rs.getString("ap_inm"));
        } catch (SQLException ignored) {}
        Timestamp ts = rs.getTimestamp("fecha_publicacion");
        if (ts != null) p.setFechaPublicacion(ts.toLocalDateTime());
        return p;
    }
}
