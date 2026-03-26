<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ejemplo.Usuario" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>

<% //Scriptlet
    String nombreUsuario = request.getParameter("nombreUsuario");
    String contraseña = request.getParameter("contraseña");
    String correoElectronico = request.getParameter("correoElectronico");
    String fechaNacimientoStr = request.getParameter("fechaNacimiento");

    if (nombreUsuario == null || nombreUsuario.trim().isEmpty() ||
        contraseña == null || contraseña.trim().isEmpty() ||
        correoElectronico == null || correoElectronico.trim().isEmpty() ||
        fechaNacimientoStr == null || fechaNacimientoStr.trim().isEmpty()) {
        request.setAttribute("error", "Todos los campos son obligatorios.");
        request.getRequestDispatcher("registro.jsp").forward(request, response);
        return;
    }

    // Validación básica del formato del correo electrónico 
    if (!correoElectronico.contains("@")) {
        request.setAttribute("error", "El formato del correo electrónico no es válido.");
        request.getRequestDispatcher("registro.jsp").forward(request, response);
        return;
    }

    Date fechaNac = null;
    try {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        fechaNac = sdf.parse(fechaNacimientoStr);
    } catch (Exception e) {
        request.setAttribute("error", "El formato de la fecha de nacimiento no es válido (YYYY-MM-DD).");
        request.getRequestDispatcher("registro.jsp").forward(request, response);
        return;
    }

    Usuario usuario = new Usuario();
    usuario.setNombreUsuario(nombreUsuario);
    usuario.setContraseña(contraseña);
    usuario.setCorreoElectronico(correoElectronico);
    usuario.setFechaNacimiento(fechaNac);

    Connection conn = null;
    PreparedStatement pstmt = null;
    String dbUrl = "jdbc:postgresql://localhost:5432/tu_base_de_datos";
    String dbUser = "tu_usuario";
    String dbPassword = "tu_contraseña";

    try {
        Class.forName("org.postgresql.Driver");
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
        String sql = "INSERT INTO usuarios (nombre_usuario, contraseña, correo_electronico, fecha_nacimiento) VALUES (?, ?, ?, ?)";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, usuario.getNombreUsuario());
        pstmt.setString(2, usuario.getContraseña());
        pstmt.setString(3, usuario.getCorreoElectronico());
        pstmt.setDate(4, new java.sql.Date(usuario.getFechaNacimiento().getTime()));
        int filasAfectadas = pstmt.executeUpdate();

        if (filasAfectadas > 0) {
            request.setAttribute("exito", "Registro exitoso ^.^!!");
        } else {
            request.setAttribute("error", "Error al registrar el usuario T.T. Por favor, inténtelo de nuevo.");
        }

    } catch (ClassNotFoundException e) {
        request.setAttribute("error", "Error: No se pudo cargar el driver de la base de datos T.T.");
        e.printStackTrace();
    } catch (SQLException e) {
        request.setAttribute("error", "Error al conectar o guardar la información en la base de datos. El nombre de usuario o correo electrónico ya existen -.-.");
        e.printStackTrace();
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
        try { if (conn != null && !conn.isClosed()) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
    }

    request.getRequestDispatcher("registro.jsp").forward(request, response);
%>