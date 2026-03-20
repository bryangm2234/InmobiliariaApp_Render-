package com.inmobiliaria.servlet;

import com.inmobiliaria.dao.*;
import com.inmobiliaria.model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class DashboardServlet extends HttpServlet {

    private final PropiedadDAO propiedadDAO = new PropiedadDAO();
    private final CitaDAO      citaDAO      = new CitaDAO();
    private final UsuarioDAO   usuarioDAO   = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Usuario u = (Usuario) session.getAttribute("usuario");
        String accion = req.getParameter("accion");

        if ("admin".equals(u.getRol())) {
            req.setAttribute("totalPropiedades",   propiedadDAO.contarDisponibles());
            req.setAttribute("totalClientes",      usuarioDAO.contarPorRol("cliente"));
            req.setAttribute("totalCitas",         citaDAO.contarPendientes());
            req.setAttribute("totalInmobiliarias", usuarioDAO.contarPorRol("inmobiliaria"));
            req.setAttribute("usuarios",           usuarioDAO.listarTodos());
            req.setAttribute("propiedades",        propiedadDAO.listarDisponibles());
            req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, resp);

        } else if ("inmobiliaria".equals(u.getRol())) {
            req.setAttribute("propiedades", propiedadDAO.listarPorInmobiliaria(u.getId()));
            req.setAttribute("citas",       citaDAO.listarPorInmobiliaria(u.getId()));
            if ("reportes".equals(accion)) {
                req.getRequestDispatcher("/views/inmobiliaria/reportes.jsp").forward(req, resp);
            } else {
                req.getRequestDispatcher("/views/inmobiliaria/dashboard.jsp").forward(req, resp);
            }

        } else if ("cliente".equals(u.getRol())) {
            req.setAttribute("propiedades", propiedadDAO.listarDisponibles());
            req.setAttribute("citas",       citaDAO.listarPorCliente(u.getId()));
            req.getRequestDispatcher("/views/cliente/dashboard.jsp").forward(req, resp);

        } else {
            req.setAttribute("propiedades", propiedadDAO.listarDisponibles());
            req.getRequestDispatcher("/views/usuario/dashboard.jsp").forward(req, resp);
        }
    }
}
