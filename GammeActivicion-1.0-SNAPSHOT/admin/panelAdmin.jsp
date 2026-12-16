<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String usuario = (String) session.getAttribute("usuario");
    String rol = (String) session.getAttribute("rol");
    String nombreCompleto = (String) session.getAttribute("nombreCompleto");
    if (usuario == null || !"administrador".equals(rol)) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Panel de Administración - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
        }
        header {
            background: rgba(0,0,0,0.3);
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo { font-size: 24px; font-weight: bold; color: #e94560; }
        .cerrar-btn {
            background: #e94560;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
        .cerrar-btn:hover { background: #d63852; }
        
        .wrapper { display: flex; min-height: calc(100vh - 80px); }
        
        /* Menú Lateral */
        .sidebar {
            width: 260px;
            background: rgba(0,0,0,0.25);
            padding: 25px 15px;
            border-right: 1px solid rgba(255,255,255,0.08);
        }
        .sidebar h3 {
            color: #e94560;
            font-size: 18px;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .sidebar a {
            display: block;
            color: #ddd;
            text-decoration: none;
            padding: 10px 14px;
            margin-bottom: 6px;
            border-radius: 6px;
            transition: all 0.25s;
            font-size: 15px;
        }
        .sidebar a:hover, .sidebar a.active {
            background: #e94560;
            color: white;
        }
        
        /* Contenido Principal */
        .content { flex: 1; padding: 30px 40px; }
        .content h1 {
            font-size: 28px;
            margin-bottom: 25px;
            color: #e94560;
        }
        
        /* Mensajes */
        .mensaje, .error {
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }
        .mensaje { background: #e8f5e9; color: #2e7d32; }
        .error { background: #ffebee; color: #c62828; }
        
        /* Tabla */
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            color: #333;
            border-radius: 8px;
            overflow: hidden;
        }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #e94560; color: white; font-weight: 600; }
        tr:hover { background: #f9f9f9; }
        
        /* Botones */
        .btn {
            padding: 7px 14px;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            font-size: 14px;
            cursor: pointer;
            display: inline-block;
        }
        .btn-editar { background: #f57c00; color: white; margin-right: 5px; }
        .btn-eliminar { background: #d32f2f; color: white; }
        
        /* Badge Rol */
        .badge {
            padding: 3px 8px;
            border-radius: 10px;
            font-size: 12px;
            font-weight: bold;
        }
        .badge-usuario { background: #e8f5e9; color: #2e7d32; }
        .badge-admin { background: #ffebee; color: #c62828; }
    </style>
</head>
<body>
    <header>
        <div class="logo">⚙️ HECTOR&MOTORS — Panel de Administración</div>
        <div>
            <span>Bienvenido, <%= nombreCompleto != null ? nombreCompleto : usuario %></span>
            <a href="../SvLogout" class="cerrar-btn">Cerrar Sesión</a>
        </div>
    </header>

    <div class="wrapper">
        <!-- Menú Lateral -->
        <div class="sidebar">
            <h3>📋 Módulos</h3>
            <a href="SvAdmin" class="active">👥 Gestión de Usuarios</a>
            
            <h3 style="margin-top: 25px;">🏍️ Catálogo</h3>
            <a href="SvCatalogoAdmin">📦 Ver Catálogo</a>
            <a href="admin/nuevaMoto.jsp">➕ Agregar Categoría / Moto</a>
            <a href="<%= request.getContextPath() %>/SvAccesorio?accion=nuevo">🔧 Agregar Repuesto</a>
            <a href="<%= request.getContextPath() %>/SvAccesorio">📋 Ver Repuestos Guardados</a>
            <a href="SvListaMotos" style="display: block; padding: 12px 15px; color: white; text-decoration: none; border-radius: 6px; margin-bottom: 5px;">
    📦 Ver lista
</a>
            <h3 style="margin-top: 25px;">💰 Ventas</h3>
            <a href="admin/nuevaVenta.jsp">➕ Agregar Venta Manual</a>
            <a href="admin/listaVentas.jsp">📊 Ver Ventas Realizadas</a>
            <a href="admin/detalleVentas.jsp">📋 Detalle de Ventas</a>
        </div>

        <!-- Contenido Principal -->
        <div class="content">
            <h1>👥 Gestión Completa de Usuarios</h1>

            <%-- Mensajes de éxito --%>
            <% 
                String msgCod = request.getParameter("mensaje");
                if (msgCod != null) {
                    String txt = "";
                    switch(msgCod) {
                        case "2": txt = "✅ Usuario eliminado correctamente"; break;
                        case "3": txt = "✅ Usuario actualizado correctamente"; break;
                    }
                    if (!txt.isEmpty()) { %><div class="mensaje"><%= txt %></div><% }
                }
            %>

            <%-- Mensajes de error --%>
            <% 
                String errCod = request.getParameter("error");
                if (errCod != null) {
                    String txt = "";
                    switch(errCod) {
                        case "6": txt = "❌ El usuario no existe"; break;
                        case "7": txt = "❌ ID inválido"; break;
                        case "8": txt = "❌ Usuario no encontrado"; break;
                        case "9": txt = "❌ Error al guardar cambios"; break;
                    }
                    if (!txt.isEmpty()) { %><div class="error"><%= txt %></div><% }
                }
            %>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Usuario</th>
                        <th>Nombre Completo</th>
                        <th>Contraseña</th>
                        <th>Rol</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    java.util.List<persistence.Usuario> lista =
                        (java.util.List<persistence.Usuario>) request.getAttribute("listaUsuarios");
                    if (lista != null) {
                        for (persistence.Usuario u : lista) {
                %>
                    <tr>
                        <td><%= u.getId() %></td>
                        <td><%= u.getUsuario() %></td>
                        <td><%= u.getNombreCompleto() != null ? u.getNombreCompleto() : "-" %></td>
                        <td><%= u.getContrasena() %></td>
                        <td>
                            <% if ("administrador".equals(u.getRol())) { %>
                                <span class="badge badge-admin">Admin</span>
                            <% } else { %>
                                <span class="badge badge-usuario">Usuario</span>
                            <% } %>
                        </td>
                        <td>
                            <a href="SvAdmin?accion=editar&id=<%= u.getId() %>" class="btn btn-editar">Editar</a>
                            <% if (!"admin".equals(u.getUsuario())) { %>
                                <a href="SvAdmin?accion=eliminar&id=<%= u.getId() %>" class="btn btn-eliminar"
                                   onclick="return confirm('¿Eliminar este usuario?')">Eliminar</a>
                            <% } %>
                        </td>
                    </tr>
                <%      }
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
