package com.inmobiliaria.servlet;

import com.inmobiliaria.dao.UsuarioDAO;
import com.inmobiliaria.model.Usuario;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class RegistroServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/registro.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String nombre    = req.getParameter("nombre");
        String apellido  = req.getParameter("apellido");
        String email     = req.getParameter("email");
        String password  = req.getParameter("password");
        String password2 = req.getParameter("password2");
        String rol       = req.getParameter("rol");
        String telefono  = req.getParameter("telefono");
        String ciudad    = req.getParameter("ciudad");

        if (nombre == null || nombre.isBlank() || email == null || email.isBlank() ||
            password == null || password.isBlank()) {
            req.setAttribute("error", "Todos los campos obligatorios deben completarse.");
            req.getRequestDispatcher("/registro.jsp").forward(req, resp); return;
        }
        if (!password.equals(password2)) {
            req.setAttribute("error", "Las contraseñas no coinciden.");
            req.getRequestDispatcher("/registro.jsp").forward(req, resp); return;
        }
        if (password.length() < 6) {
            req.setAttribute("error", "La contraseña debe tener al menos 6 caracteres.");
            req.getRequestDispatcher("/registro.jsp").forward(req, resp); return;
        }
        if (usuarioDAO.existeEmail(email.trim())) {
            req.setAttribute("error", "El email ya está registrado.");
            req.getRequestDispatcher("/registro.jsp").forward(req, resp); return;
        }
        if (rol == null || (!rol.equals("cliente") && !rol.equals("inmobiliaria"))) {
            rol = "cliente";
        }
        Usuario u = new Usuario();
        u.setNombre(nombre.trim());
        u.setApellido(apellido != null ? apellido.trim() : "");
        u.setEmail(email.trim().toLowerCase());
        u.setPassword(password);
        u.setRol(rol);
        u.setTelefono(telefono);
        u.setCiudad(ciudad);

        if (usuarioDAO.registrar(u)) {
            req.setAttribute("exito", "¡Registro exitoso! Ahora puedes iniciar sesión.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Error al registrar. Intenta de nuevo.");
            req.getRequestDispatcher("/registro.jsp").forward(req, resp);
        }
    }
}
