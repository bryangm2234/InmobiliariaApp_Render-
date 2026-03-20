package com.inmobiliaria.servlet;

import com.inmobiliaria.dao.*;
import com.inmobiliaria.model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    private final UsuarioDAO   usuarioDAO   = new UsuarioDAO();
    private final PropiedadDAO propiedadDAO = new PropiedadDAO();
    private final CitaDAO      citaDAO      = new CitaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            resp.sendRedirect(req.getContextPath() + "/login"); return;
        }
        Usuario u = (Usuario) session.getAttribute("usuario");
        if (!"admin".equals(u.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/dashboard"); return;
        }
        String accion = req.getParameter("accion");
        if (accion == null) accion = "dashboard";

        if ("usuarios".equals(accion)) {
            req.setAttribute("usuarios", usuarioDAO.listarTodos());
            req.getRequestDispatcher("/views/admin/gestion-usuarios.jsp").forward(req, resp);
        } else if ("propiedades".equals(accion)) {
            req.setAttribute("propiedades", propiedadDAO.listarDisponibles());
            req.getRequestDispatcher("/views/admin/gestion-propiedades.jsp").forward(req, resp);
        } else if ("reportes".equals(accion)) {
            req.setAttribute("totalPropiedades",   propiedadDAO.contarDisponibles());
            req.setAttribute("totalClientes",      usuarioDAO.contarPorRol("cliente"));
            req.setAttribute("totalInmobiliarias", usuarioDAO.contarPorRol("inmobiliaria"));
            req.setAttribute("totalCitas",         citaDAO.contarPendientes());
            req.getRequestDispatcher("/views/admin/reportes.jsp").forward(req, resp);
        } else if ("toggleUsuario".equals(accion)) {
            int id = Integer.parseInt(req.getParameter("id"));
            boolean act = "true".equals(req.getParameter("activo"));
            usuarioDAO.toggleActivo(id, act);
            resp.sendRedirect(req.getContextPath() + "/admin?accion=usuarios");
        } else {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        }
    }
}
