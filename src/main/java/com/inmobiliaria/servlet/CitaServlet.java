package com.inmobiliaria.servlet;

import com.inmobiliaria.dao.CitaDAO;
import com.inmobiliaria.model.Cita;
import com.inmobiliaria.model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;

public class CitaServlet extends HttpServlet {

    private final CitaDAO dao = new CitaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            resp.sendRedirect(req.getContextPath() + "/login"); return;
        }
        String accion = req.getParameter("accion");
        if (accion == null) accion = "listar";
        Usuario u = (Usuario) session.getAttribute("usuario");

        if ("aprobar".equals(accion)) {
            dao.actualizarEstado(Integer.parseInt(req.getParameter("id")), "aprobada");
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        } else if ("rechazar".equals(accion)) {
            dao.actualizarEstado(Integer.parseInt(req.getParameter("id")), "rechazada");
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        } else {
            if ("cliente".equals(u.getRol())) {
                req.setAttribute("citas", dao.listarPorCliente(u.getId()));
                req.getRequestDispatcher("/views/cliente/mis-citas.jsp").forward(req, resp);
            } else {
                req.setAttribute("citas", dao.listarPorInmobiliaria(u.getId()));
                req.getRequestDispatcher("/views/inmobiliaria/solicitudes-citas.jsp").forward(req, resp);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            resp.sendRedirect(req.getContextPath() + "/login"); return;
        }
        Usuario u = (Usuario) session.getAttribute("usuario");
        Cita c = new Cita();
        c.setIdCliente(u.getId());
        c.setIdPropiedad(Integer.parseInt(req.getParameter("idPropiedad")));
        c.setFechaCita(LocalDate.parse(req.getParameter("fechaCita")));
        c.setHoraCita(LocalTime.parse(req.getParameter("horaCita")));
        c.setNotas(req.getParameter("notas"));
        dao.insertar(c);
        resp.sendRedirect(req.getContextPath() + "/citas");
    }
}
