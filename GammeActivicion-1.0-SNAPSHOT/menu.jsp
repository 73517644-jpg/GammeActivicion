<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String usuario = (String) session.getAttribute("usuario");
    String nombreCompleto = (String) session.getAttribute("nombreCompleto");
    if (usuario == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hector&Motors - Menú Principal</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
        }
        header {
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo { font-size: 24px; font-weight: bold; color: #e94560; }
        .user-info { display: flex; align-items: center; gap: 20px; }
        .logout-btn {
            background: #e94560;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
        .logout-btn:hover { background: #d63852; }
        h1 { text-align: center; margin-top: 40px; font-size: 36px; }
        .grid {
            max-width: 1200px;
            margin: 50px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
        }
        @media (max-width: 768px) {
            .grid { grid-template-columns: repeat(2, 1fr); }
        }
        @media (max-width: 480px) {
            .grid { grid-template-columns: 1fr; }
        }
        .card {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 12px;
            padding: 40px 25px;
            text-align: center;
            text-decoration: none;
            color: white;
            transition: all 0.3s ease;
        }
        .card:hover {
            background: rgba(233, 69, 96, 0.1);
            border-color: #e94560;
            transform: translateY(-5px);
        }
        .icon { font-size: 48px; margin-bottom: 15px; }
        .card h3 { font-size: 22px; color: #e94560; margin-bottom: 10px; }
        .card p { font-size: 14px; color: #aaa; }
        .card:nth-child(4) { grid-column: 2; }
    </style>
</head>
<body>
    <header>
        <div class="logo">HECTOR&MOTORS</div>
        <div class="user-info">
            <span>Bienvenido, <%= nombreCompleto != null ? nombreCompleto : usuario %></span>
            <form action="SvLogout" method="post" style="margin:0;">
                <button type="submit" class="logout-btn" style="border:none; cursor:pointer;">Cerrar Sesión</button>
            </form>
        </div>
    </header>

    <h1>Menú Principal</h1>

    <div class="grid">
        <a href="SvCatalogo" class="card">
            <div class="icon">🎯</div>
            <h3>Catalogos</h3>
            <p>Consulta tu colección de accesorios</p>
        </a>

        <a href="tienda.jsp" class="card">
            <div class="icon">🛒</div>
            <h3>Tienda</h3>
            <p>Explora nuevos lanzamientos de Accesorios</p>
        </a>

        <a href="carrito.jsp" class="card">
            <div class="icon">👤</div>
            <h3>Carrito</h3>
            <p>Paga y separa tu Accesorio</p>
        </a>

        <a href="configuracion.jsp" class="card">
            <div class="icon">⚙️</div>
            <h3>Configuración</h3>
            <p>Preferencias de tu cuenta</p>
        </a>
    </div>
</body>
</html>
