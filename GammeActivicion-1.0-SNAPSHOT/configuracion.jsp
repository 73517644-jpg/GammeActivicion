<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    String nombreCompleto = (String) session.getAttribute("nombreCompleto");
    String usuario = (String) session.getAttribute("usuario");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Configuración - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
            padding: 40px;
        }
        .container { max-width: 800px; margin: 0 auto; }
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
        .card {
            background: rgba(255,255,255,0.05);
            border-radius: 12px;
            padding: 30px;
            border: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 20px;
        }
        label { display: block; margin-bottom: 5px; font-weight: 600; color: #ccc; }
        input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #444;
            border-radius: 6px;
            background: rgba(0,0,0,0.2);
            color: white;
        }
        button {
            background: #e94560;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }
        button:hover { background: #d63852; }
    </style>
</head>
<body>
    <div class="container">
        <a href="menu.jsp" class="back-btn">← Volver al Menú</a>
        
        <h1>⚙️ Configuración de tu Cuenta</h1>
        
        <div class="card">
            <h3>Información Personal</h3>
            <br>
            <label>Nombre Completo:</label>
            <input type="text" value="<%= nombreCompleto != null ? nombreCompleto : "" %>" readonly>
            
            <label>Usuario:</label>
            <input type="text" value="<%= usuario %>" readonly>
            
            <button>Editar Información</button>
        </div>
        
        <div class="card">
            <h3>Seguridad</h3>
            <br>
            <label>Nueva Contraseña:</label>
            <input type="password" placeholder="Escribe tu nueva contraseña">
            
            <label>Confirmar Contraseña:</label>
            <input type="password" placeholder="Repite tu nueva contraseña">
            
            <button> Cambiar Contraseña</button>
        </div>
    </div>
</body>
</html>
