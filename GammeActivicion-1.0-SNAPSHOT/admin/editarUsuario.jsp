<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String usuario = (String) session.getAttribute("usuario");
    String rol = (String) session.getAttribute("rol");
    if (usuario == null || !"administrador".equals(rol)) {
        response.sendRedirect("../index.jsp");
        return;
    }
    persistence.Usuario usuEditar = (persistence.Usuario) request.getAttribute("usuarioEditar");
    if (usuEditar == null) {
        response.sendRedirect("SvAdmin");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Usuario - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }
        .form-box {
            background: white;
            color: #333;
            border-radius: 12px;
            padding: 35px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.3);
        }
        h2 { text-align: center; margin-bottom: 25px; color: #e94560; }
        label { display: block; margin-bottom: 6px; font-weight: 600; }
        input, select {
            width: 100%; padding: 10px; margin-bottom: 16px;
            border: 1px solid #ddd; border-radius: 6px; font-size: 14px;
        }
        .btn-group { display: flex; gap: 10px; margin-top: 10px; }
        .btn {
            padding: 12px 20px; border: none; border-radius: 6px; font-size: 15px; font-weight: bold; cursor: pointer;
            flex: 1;
        }
        .btn-guardar { background: #e94560; color: white; }
        .btn-cancelar { 
            background: #777; color: white; 
            text-decoration: none; text-align: center; display: inline-block; 
        }
        .ayuda { font-size: 12px; color: #888; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="form-box">
        <h2>✏️ Editar Usuario</h2>
        
        <form action="SvAdmin" method="post">
            <input type="hidden" name="accion" value="guardarEdicion">
            <input type="hidden" name="id" value="<%= usuEditar.getId() %>">
            
            <label>Nombre Completo:</label>
            <input type="text" name="nombreCompleto" value="<%= usuEditar.getNombreCompleto() != null ? usuEditar.getNombreCompleto() : "" %>" required>
            
            <label>Nombre de Usuario:</label>
            <input type="text" name="usuario" value="<%= usuEditar.getUsuario() %>" required>
            
            <label>Nueva Contraseña:</label>
            <input type="password" name="contrasena" placeholder="Deja vacío para no cambiarla">
            <p class="ayuda">⚠️ Déjalo en blanco si no quieres cambiar la contraseña actual</p>
            
            <label>Rol:</label>
            <select name="rol">
                <option value="usuario" <%= "usuario".equals(usuEditar.getRol()) ? "selected" : "" %>>Usuario</option>
                <option value="administrador" <%= "administrador".equals(usuEditar.getRol()) ? "selected" : "" %>>Administrador</option>
            </select>
            
            <div class="btn-group">
                <button type="submit" class="btn btn-guardar">💾 Guardar Cambios</button>
                <a href="SvAdmin" class="btn btn-cancelar">❌ Cancelar</a>
            </div>
        </form>
    </div>
</body>
</html>
