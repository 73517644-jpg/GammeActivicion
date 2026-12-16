<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="persistence.Moto" %>

<%
    String usuario = (String) session.getAttribute("usuario");
    String rol = (String) session.getAttribute("rol");
    if (usuario == null || !"administrador".equals(rol)) {
        response.sendRedirect("../index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catálogo - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
            padding: 30px;
        }
        .back-btn {
            background: #e94560;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            display: inline-block;
            margin-bottom: 20px;
        }
        h1 { color: #e94560; text-align: center; margin-bottom: 30px; }
        .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 25px; }
        .card {
            background: rgba(22, 33, 62, 0.85);
            border-radius: 12px;
            padding: 20px;
            border: 1px solid rgba(233, 69, 96, 0.3);
        }
        .moto-img {
            width: 100%;
            height: 180px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            border-radius: 8px;
            overflow: hidden;
            background: rgba(0,0,0,0.3);
        }
        .moto-img img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }
        .moto-icon { font-size: 60px; color: #e94560; }
        h2 { color: #e94560; margin-bottom: 10px; font-size: 18px; }
        p { color: #ccc; font-size: 14px; margin-bottom: 15px; }
        .no-data { text-align: center; padding: 50px; color: #888; }
    </style>
</head>
<body>
    <a href="<%= request.getContextPath() %>/SvAdmin" class="back-btn">← Volver al Panel</a>


    <h1>📦 Catálogo de Productos</h1>

    <%
        List<Moto> listaMotos = (List<Moto>) request.getAttribute("listaMotos");
        if (listaMotos == null || listaMotos.isEmpty()) {
    %>
        <div class="no-data">
            <h3>No hay motos registradas aún</h3>
            <p>Ve a "Agregar Categoría/Moto" para registrar la primera</p>
        </div>
    <%
        } else {
    %>
    <div class="grid">
    <%
        for (Moto moto : listaMotos) {
    %>
        <div class="card">
            <div class="moto-img">
                <%
                    String imgUrl = moto.getImagenUrl();
                    if (imgUrl != null && !imgUrl.trim().isEmpty()) {
                %>
                    <img src="<%= request.getContextPath() %>/<%= imgUrl %>" alt="<%= moto.getNombre() %>">
                <%
                    } else {
                %>
                    <div class="moto-icon">🏍️</div>
                <%
                    }
                %>
            </div>
            <h2><%= moto.getNombre() %></h2>
            <p><%= moto.getDescripcion() %></p>
        </div>
    <%
        }
    %>
    </div>
    <%
        }
    %>
</body>
</html>
