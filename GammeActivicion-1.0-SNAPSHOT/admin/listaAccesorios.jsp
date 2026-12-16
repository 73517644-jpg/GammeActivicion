<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.util.List, persistence.Accesorio" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Accesorios</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #1a1a2e; color: white; padding: 20px; }
        h2 { margin-bottom: 20px; color: #e63946; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #2a2a4e; vertical-align: middle; }
        th { background: #e63946; }
        .stock { 
            background: #2ecc71; 
            color: white;
            padding: 5px 12px; 
            border-radius: 20px; 
            font-weight: bold;
            text-align: center;
            display: inline-block;
            min-width: 40px;
        }
        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            font-size: 13px;
            margin-right: 4px;
            cursor: pointer;
            display: inline-block;
        }
        .btn-editar { background: #f39c12; color: white; }
        .btn-eliminar { background: #e74c3c; color: white; }
        .btn-nuevo { background: #2ecc71; color: white; margin-top: 20px; }
        .btn-volver { background: #555; color: white; margin-top: 20px; }
        .btn:hover { opacity: 0.9; }
        .acciones { white-space: nowrap; }
        .mensaje { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .exito { background: #2ecc7133; color: #2ecc71; }
        .error { background: #e74c3c33; color: #e74c3c; }
        .imagen-celda {
            width: 80px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 4px;
            overflow: hidden;
            background: #2a2a4e;
        }
        .imagen-celda img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .sin-imagen {
            font-size: 11px;
            color: #666;
        }
        a { color: #e63946; text-decoration: none; }
    </style>
</head>
<body>
    <h2>📦 Lista de Accesorios</h2>

    <% if (request.getParameter("mensaje") != null) { %>
        <div class="mensaje exito">
            <%= "exito".equals(request.getParameter("mensaje")) ? "✅ Accesorio guardado correctamente" : "" %>
            <%= "actualizado".equals(request.getParameter("mensaje")) ? "✅ Stock actualizado correctamente" : "" %>
            <%= "eliminado".equals(request.getParameter("mensaje")) ? "✅ Accesorio eliminado correctamente" : "" %>
        </div>
    <% } %>

    <% if (request.getParameter("error") != null) { %>
        <div class="mensaje error">
            <%= "formato".equals(request.getParameter("error")) ? "❌ Formato de imagen no válido" : "" %>
            <%= "datos".equals(request.getParameter("error")) ? "❌ Verifica los datos ingresados" : "" %>
        </div>
    <% } %>
    
    <table>
        <tr>
            <th>Imagen</th>
            <th>Nombre</th>
            <th>Descripción</th>
            <th>Precio</th>
            <th>Stock</th>
            <th>Moto Asignada</th>
            <th>Acciones</th>
        </tr>
        <%
            List<Accesorio> lista = (List<Accesorio>) request.getAttribute("listaAccesorios");
            if (lista != null && !lista.isEmpty()) {
                for (Accesorio acc : lista) {
        %>
        <tr>
            <td>
                <div class="imagen-celda">
                    <% if (acc.getImagenUrl() != null && !acc.getImagenUrl().isEmpty()) { %>
                        <img src="<%= request.getContextPath() %>/<%= acc.getImagenUrl() %>" 
                             alt="<%= acc.getNombre() %>"
                             onerror="this.parentElement.innerHTML='<span class=\\'sin-imagen\\'>Sin imagen</span>'">
                    <% } else { %>
                        <span class="sin-imagen">Sin imagen</span>
                    <% } %>
                </div>
            </td>
            <td><strong><%= acc.getNombre() %></strong></td>
            <td><%= acc.getDescripcion() != null ? acc.getDescripcion() : "" %></td>
            <td>S/ <%= acc.getPrecio() %></td>
            <td style="text-align: center;"><span class="stock"><%= acc.getCantidad() != null ? acc.getCantidad() : 1 %></span></td>
            <td><%= acc.getMoto() != null ? acc.getMoto().getNombre() : "Sin moto" %></td>
            <td class="acciones">
                <a href="SvAccesorio?accion=editar&id=<%= acc.getId() %>" class="btn btn-editar">✏️ Editar</a>
                <a href="SvAccesorio?accion=eliminar&id=<%= acc.getId() %>" class="btn btn-eliminar" 
                   onclick="return confirm('¿Seguro que quieres eliminar este accesorio?')">🗑️ Eliminar</a>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="7" style="text-align: center; padding: 30px; color: #888;">
                No hay accesorios registrados. <a href="SvAccesorio?accion=nuevo">Agrega el primero</a>
            </td>
        </tr>
        <% } %>
    </table>
    
    <br>
    <a href="SvAccesorio?accion=nuevo" class="btn btn-nuevo">➕ Nuevo Accesorio</a>
    <br><br>
    <a href="SvAdmin" class="btn btn-volver">← Volver al Panel</a>
</body>
</html>
