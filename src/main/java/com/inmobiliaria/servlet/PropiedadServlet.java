package com.inmobiliaria.servlet;

import com.inmobiliaria.dao.PropiedadDAO;
import com.inmobiliaria.model.Propiedad;
import com.inmobiliaria.model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

public class PropiedadServlet extends HttpServlet {

    private final PropiedadDAO dao = new PropiedadDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String accion = req.getParameter("accion");
        if (accion == null) accion = "listar";

        if ("buscar".equals(accion)) {
            String tipo      = req.getParameter("tipo");
            String operacion = req.getParameter("operacion");
            String ciudad    = req.getParameter("ciudad");
            String pMin      = req.getParameter("precioMin");
            String pMax      = req.getParameter("precioMax");
            Double precioMin = (pMin != null && !pMin.isBlank()) ? Double.parseDouble(pMin) : null;
            Double precioMax = (pMax != null && !pMax.isBlank()) ? Double.parseDouble(pMax) : null;
            req.setAttribute("propiedades",      dao.buscar(tipo, operacion, ciudad, precioMin, precioMax));
            req.setAttribute("filtroTipo",       tipo);
            req.setAttribute("filtroOperacion",  operacion);
            req.setAttribute("filtroCiudad",     ciudad);
            req.getRequestDispatcher("/views/cliente/buscar-propiedades.jsp").forward(req, resp);
        } else if ("detalle".equals(accion)) {
            int id = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("propiedad", dao.buscarPorId(id));
            req.getRequestDispatcher("/views/cliente/detalle-propiedad.jsp").forward(req, resp);
        } else if ("formulario".equals(accion)) {
            if (!checkInmobiliaria(req, resp)) return;
            String idStr = req.getParameter("id");
            if (idStr != null && !idStr.isBlank()) {
                req.setAttribute("propiedad", dao.buscarPorId(Integer.parseInt(idStr)));
            }
            req.getRequestDispatcher("/views/inmobiliaria/formulario-propiedad.jsp").forward(req, resp);
        } else if ("eliminar".equals(accion)) {
            if (!checkInmobiliaria(req, resp)) return;
            int id = Integer.parseInt(req.getParameter("id"));
            dao.eliminar(id);
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        } else {
            req.setAttribute("propiedades", dao.listarDisponibles());
            req.getRequestDispatcher("/views/cliente/buscar-propiedades.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!checkInmobiliaria(req, resp)) return;
        HttpSession session = req.getSession(false);
        Usuario u = (Usuario) session.getAttribute("usuario");

        String idStr = req.getParameter("id");
        Propiedad p = new Propiedad();
        if (idStr != null && !idStr.isBlank()) p.setId(Integer.parseInt(idStr));
        p.setTitulo(req.getParameter("titulo"));
        p.setDescripcion(req.getParameter("descripcion"));
        p.setTipo(req.getParameter("tipo"));
        p.setOperacion(req.getParameter("operacion"));
        p.setPrecio(new BigDecimal(req.getParameter("precio")));
        p.setDireccion(req.getParameter("direccion"));
        p.setCiudad(req.getParameter("ciudad"));
        p.setBarrio(req.getParameter("barrio"));
        String area = req.getParameter("areaM2");
        p.setAreaM2(area != null && !area.isBlank() ? new BigDecimal(area) : BigDecimal.ZERO);
        String hab = req.getParameter("habitaciones");
        p.setHabitaciones(hab != null && !hab.isBlank() ? Integer.parseInt(hab) : 0);
        String ban = req.getParameter("banos");
        p.setBanos(ban != null && !ban.isBlank() ? Integer.parseInt(ban) : 0);
        p.setParqueadero("on".equals(req.getParameter("parqueadero")));
        p.setFotoUrl(req.getParameter("fotoUrl"));
        p.setDisponible("on".equals(req.getParameter("disponible")));
        p.setDestacada("on".equals(req.getParameter("destacada")));
        p.setIdInmobiliaria(u.getId());

        if (p.getId() > 0) dao.actualizar(p); else dao.insertar(p);
        resp.sendRedirect(req.getContextPath() + "/dashboard");
    }

    private boolean checkInmobiliaria(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            resp.sendRedirect(req.getContextPath() + "/login"); return false;
        }
        Usuario u = (Usuario) session.getAttribute("usuario");
        if (!"inmobiliaria".equals(u.getRol()) && !"admin".equals(u.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/dashboard"); return false;
        }
        return true;
    }
}
