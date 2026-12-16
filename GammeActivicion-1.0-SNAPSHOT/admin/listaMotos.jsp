<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, persistence.Moto" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Motos</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            padding: 30px;
        }
        .btn-volver {
            display: inline-block;
            background: #e63946;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 6px;
            margin-bottom: 20px;
        }
        .btn-volver:hover { background: #c02936; }
        h1 {
            text-align: center;
            color: #e63946;
            margin-bottom: 25px;
            font-size: 28px;
        }
        .mensaje {
            background: #2ecc71;
            color: white;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }
        .mensaje.error { background: #e74c3c; }
        .btn-nuevo {
            display: inline-block;
            background: #2ecc71;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            margin-bottom: 25px;
        }
        .btn-nuevo:hover { background: #27ae60; }
        .contenedor {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
        }
        .tarjeta {
            background: #16213e;
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid #2a2a4e;
        }
        .imagen {
            width: 100%;
            height: 180px;
            background: #2a2a4e;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .imagen img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .sin-img {
            color: #666;
            font-size: 14px;
        }
        .info {
            padding: 18px;
        }
        .info h3 {
            color: white;
            font-size: 18px;
            margin-bottom: 8px;
        }
        .info .desc {
            color: #aaa;
            font-size: 13px;
            margin-bottom: 15px;
            min-height: 40px;
        }
        .acciones {
            display: flex;
            gap: 10px;
        }
        .btn-editar {
            flex: 1;
            background: #f39c12;
            color: white;
            border: none;
            padding: 8px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
        }
        .btn-editar:hover { background: #d68910; }
        .btn-eliminar {
            flex: 1;
            background: #e74c3c;
            color: white;
            border: none;
            padding: 8px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }
        .btn-eliminar:hover { background: #c0392b; }
        .vacio {
            text-align: center;
            color: #888;
            padding: 50px;
            font-size: 18px;
            grid-column: 1 / -1;
        }
    </style>
</head>
<body>

    <a href="../SvAdmin" class="btn-volver">← Volver al Panel</a>

    <% if (request.getParameter("mensaje") != null) { 
        String msg = request.getParameter("mensaje").replace("+", " ");
        boolean esError = msg.toLowerCase().contains("error");
    %>
    <div class="mensaje <%= esError ? "error" : "" %>"><%= msg %></div>
    <% } %>

    <h1>🏍️ Gestión de Motos / Categorías</h1>
    
    <div style="text-align: center; margin-bottom: 20px;">
        <a href="nuevaMoto.jsp" class="btn-nuevo">➕ Agregar Nueva Moto</a>
    </div>

    <div class="contenedor">
    <%
        List<Moto> lista = (List<Moto>) request.getAttribute("listaMotos");
        if (lista != null && !lista.isEmpty()) {
            for (Moto m : lista) {
    %>
        <div class="tarjeta">
            <div class="imagen">
                <% if (m.getImagenUrl() != null && !m.getImagenUrl().isEmpty()) { %>
                    <img src="<%= request.getContextPath() %>/imagenes/motos/<%= m.getImagenUrl() %>" 
                         alt="<%= m.getNombre() %>"
                         onerror="this.parentElement.innerHTML='<span class=\\'sin-img\\'>Sin imagen</span>'">
                <% } else { %>
                    <span class="sin-img">Sin imagen</span>
                <% } %>
            </div>
            <div class="info">
                <h3><%= m.getNombre() %></h3>
                <p class="desc"><%= m.getDescripcion() != null ? m.getDescripcion() : "" %></p>
                
                <div class="acciones">
                    <a href="${pageContext.request.contextPath}/SvMoto?accion=editar&id=<%= m.getId() %>" class="btn-editar">✏️ Editar</a>

                    <form action="${pageContext.request.contextPath}/SvMoto" method="post" style="flex:1;" onsubmit="return confirm('¿Eliminar esta moto?');">
    <input type="hidden" name="accion" value="eliminar">
    <input type="hidden" name="id" value="<%= m.getId() %>">
    <button type="submit" class="btn-eliminar">🗑️ Eliminar</button>
</form>

                </div>
            </div>
        </div>
    <%
            }
        } else {
    %>
        <div class="vacio">
            😕 No hay motos registradas aún<br><br>
            <a href="nuevaMoto.jsp" class="btn-nuevo">➕ Registrar la primera</a>
        </div>
    <% } %>
    </div>
</body>
</html>
