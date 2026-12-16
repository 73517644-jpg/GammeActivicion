<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GameActivision - Iniciar Sesión</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-box {
            background: white;
            border-radius: 12px;
            padding: 40px 30px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.3);
        }
        .logo {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            color: #e94560;
            margin-bottom: 30px;
        }
        .error {
            background: #ffebee;
            color: #c62828;
            padding: 10px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }
        .success {
            background: #e8f5e9;
            color: #2e7d32;
            padding: 10px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
        }
        .tab-buttons {
            display: flex;
            margin-bottom: 25px;
            border-bottom: 2px solid #eee;
        }
        .tab-btn {
            flex: 1;
            padding: 10px;
            background: none;
            border: none;
            font-size: 16px;
            cursor: pointer;
            color: #777;
        }
        .tab-btn.active {
            color: #e94560;
            border-bottom: 2px solid #e94560;
            font-weight: bold;
        }
        .form-container {
            display: none;
        }
        .form-container.active {
            display: block;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
        }
        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
        }
        input:focus {
            outline: none;
            border-color: #e94560;
        }
        .btn {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-primary {
            background: #e94560;
            color: white;
        }
        .btn-primary:hover {
            background: #d63852;
        }
    </style>
</head>
<body>
    <div class="login-box">
        <div class="logo">🎮 GameActivision</div>

        <%-- ✅ Mensajes de error usando códigos --%>
        <% 
            String errorCodigo = request.getParameter("error");
            if (errorCodigo != null) {
                String mensajeError = "";
                switch(errorCodigo) {
                    case "1": mensajeError = "Completa todos los campos"; break;
                    case "2": mensajeError = "Usuario o contraseña incorrectos"; break;
                    case "3": mensajeError = "Error de conexión con la base de datos"; break;
                }
                if (!mensajeError.isEmpty()) { 
        %>
            <div class="error"><%= mensajeError %></div>
        <%      }
            } 
        %>

        <%-- ✅ Mensajes de éxito --%>
        <% 
            String msgCodigo = request.getParameter("mensaje");
            if (msgCodigo != null) {
                String mensajeOk = "";
                switch(msgCodigo) {
                    case "1": mensajeOk = "Sesión cerrada correctamente"; break;
                    case "2": mensajeOk = "Cuenta creada exitosamente. Inicia sesión"; break;
                }
                if (!mensajeOk.isEmpty()) { 
        %>
            <div class="success"><%= mensajeOk %></div>
        <%      }
            } 
        %>

        <div class="tab-buttons">
            <button class="tab-btn active" onclick="showTab('login')">Iniciar Sesión</button>
            <button class="tab-btn" onclick="showTab('registro')">Crear Cuenta</button>
        </div>

        <div id="loginForm" class="form-container active">
            <form action="SvLogin" method="post">
                <label>Usuario:</label>
                <input type="text" name="usuario" required>

                <label>Contraseña:</label>
                <input type="password" name="contrasena" required>

                <button type="submit" class="btn btn-primary">Iniciar Sesión</button>
            </form>
        </div>

        <div id="registroForm" class="form-container">
            <form action="SvRegistro" method="post">
                <label>Nombre Completo:</label>
                <input type="text" name="nombreCompleto" required>

                <label>Usuario:</label>
                <input type="text" name="usuario" required>

                <label>Contraseña:</label>
                <input type="password" name="contrasena" required>

                <button type="submit" class="btn btn-primary">Crear Cuenta</button>
            </form>
        </div>
    </div>

    <script>
        function showTab(tab) {
            document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
            document.querySelectorAll('.form-container').forEach(form => form.classList.remove('active'));
            
            if (tab === 'login') {
                document.querySelectorAll('.tab-btn')[0].classList.add('active');
                document.getElementById('loginForm').classList.add('active');
            } else {
                document.querySelectorAll('.tab-btn')[1].classList.add('active');
                document.getElementById('registroForm').classList.add('active');
            }
        }
    </script>
</body>
</html>
