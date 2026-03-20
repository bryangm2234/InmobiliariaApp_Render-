package com.inmobiliaria.servlet;

import com.inmobiliaria.dao.UsuarioDAO;
import com.inmobiliaria.model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("usuario") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard"); return;
        }
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String email    = req.getParameter("email");
        String password = req.getParameter("password");
        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            req.setAttribute("error", "Por favor ingresa email y contraseña.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp); return;
        }
        Usuario usuario = usuarioDAO.autenticar(email.trim(), password);
        if (usuario == null) {
            req.setAttribute("error", "Credenciales incorrectas. Intenta de nuevo.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp); return;
        }
        HttpSession session = req.getSession(true);
        session.setAttribute("usuario", usuario);
        session.setAttribute("rol", usuario.getRol());
        session.setMaxInactiveInterval(30 * 60);
        resp.sendRedirect(req.getContextPath() + "/dashboard");
    }
}
