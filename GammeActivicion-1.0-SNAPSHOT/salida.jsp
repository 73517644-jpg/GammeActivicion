<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cerrar Sesión - GameActivision</title>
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
                color: white;
            }
            .logout-box {
                background: white;
                color: #333;
                border-radius: 12px;
                padding: 50px 40px;
                text-align: center;
                box-shadow: 0 8px 32px rgba(0,0,0,0.3);
                max-width: 400px;
                width: 100%;
            }
            .logout-box h1 {
                color: #e94560;
                margin-bottom: 15px;
                font-size: 28px;
            }
            .logout-box p {
                color: #666;
                margin-bottom: 30px;
                font-size: 16px;
            }
            .btn {
                display: inline-block;
                padding: 14px 30px;
                background: #e94560;
                color: white;
                text-decoration: none;
                border-radius: 6px;
                font-weight: bold;
                transition: background 0.3s;
            }
            .btn:hover {
                background: #d63852;
            }
        </style>
    </head>
    <body>
        <div class="logout-box">
            <h1>¡Sesión cerrada!</h1>
            <p>Has salido de GameActivision correctamente.<br>¡Vuelve pronto!</p>
            <a href="index.jsp" class="btn">Volver a Iniciar Sesión</a>
        </div>
    </body>
</html>
