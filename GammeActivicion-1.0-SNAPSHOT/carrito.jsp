<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Carrito - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
            padding: 40px;
        }
        .container { max-width: 1200px; margin: 0 auto; }
        .back-btn {
            display: inline-block;
            background: #e94560;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            margin-bottom: 30px;
        }
        h1 { color: #e94560; margin-bottom: 30px; }
        .content {
            background: rgba(255,255,255,0.05);
            border-radius: 12px;
            padding: 40px;
            border: 1px solid rgba(255,255,255,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="menu.jsp" class="back-btn">← Volver al Menú</a>
        
        <h1>👤 Carrito</h1>
        
        <div class="content">
            <h2>Tus productos seleccionados</h2>
            <p>Aquí verás los accesorios que has seleccionado para comprar o separar.</p>
            <br>
            <p><strong>Tu carrito está vacío por ahora.</strong></p>
        </div>
    </div>
</body>
</html>
