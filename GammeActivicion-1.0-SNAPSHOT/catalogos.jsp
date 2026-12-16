<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, persistence.Accesorio" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catálogo de Productos</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            padding: 30px;
        }
        h1 {
            text-align: center;
            color: #e63946;
            margin-bottom: 40px;
            font-size: 28px;
        }
        .contenedor {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }
        .tarjeta {
            background: #16213e;
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid #2a2a4e;
            transition: transform 0.3s ease;
        }
        .tarjeta:hover {
            transform: translateY(-5px);
            border-color: #e63946;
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
            margin-bottom: 12px;
            min-height: 40px;
        }
        .info .precio {
            color: #2ecc71;
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 8px;
        }
        .info .stock {
            display: inline-block;
            background: #e63946;
            color: white;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            margin-bottom: 12px;
        }
        .btn-carrito {
            width: 100%;
            background: #2ecc71;
            color: white;
            border: none;
            padding: 10px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-carrito:hover { background: #27ae60; }
        .btn-volver {
            display: inline-block;
            margin-top: 30px;
            padding: 10px 20px;
            background: #555;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }
        .btn-volver:hover { background: #444; }
        .vacio {
            text-align: center;
            color: #888;
            padding: 50px;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <h1>📦 Catálogo de Productos</h1>

    <div class="contenedor">
    <%
        List<Accesorio> lista = (List<Accesorio>) request.getAttribute("listaAccesorios");
        if (lista != null && !lista.isEmpty()) {
            for (Accesorio acc : lista) {
    %>
        <div class="tarjeta">
            <div class="imagen">
                <% if (acc.getImagenUrl() != null && !acc.getImagenUrl().isEmpty()) { %>
                    <img src="<%= request.getContextPath() %>/<%= acc.getImagenUrl() %>" 
                         alt="<%= acc.getNombre() %>"
                         onerror="this.parentElement.innerHTML='<span class=\\'sin-img\\'>Sin imagen</span>'">
                <% } else { %>
                    <span class="sin-img">Sin imagen</span>
                <% } %>
            </div>
            <div class="info">
                <h3><%= acc.getNombre() %></h3>
                <p class="desc"><%= acc.getDescripcion() != null ? acc.getDescripcion() : "" %></p>
                <p class="precio">S/ <%= acc.getPrecio() %></p>
                <span class="stock">Disponible: <%= acc.getCantidad() != null ? acc.getCantidad() : 0 %></span>
                <button class="btn-carrito">🛒 Añadir al Carrito</button>
            </div>
        </div>
    <%
            }
        } else {
    %>
        <div class="vacio" style="grid-column: 1 / -1;">
            😕 No hay productos disponibles en este momento
        </div>
    <% } %>
    </div>

    <div style="text-align: center;">
        <a href="menu.jsp" class="btn-volver">← Volver al Inicio</a>
    </div>
</body>
</html>
