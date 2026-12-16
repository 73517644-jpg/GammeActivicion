<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="persistence.Moto" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar Moto / Categoría</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            padding: 30px;
        }
        .btn-volver {
            background: #e63946;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 15px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-bottom: 40px;
        }
        .btn-volver:hover { background: #c02936; }
        .form-container {
            display: flex;
            justify-content: center;
        }
        .form-card {
            background: #16213e;
            padding: 40px;
            border-radius: 12px;
            border: 2px solid #f39c12;
            width: 100%;
            max-width: 480px;
        }
        h2 {
            color: #f39c12;
            text-align: center;
            margin-bottom: 30px;
            font-size: 26px;
        }
        .campo {
            margin-bottom: 22px;
        }
        label {
            display: block;
            color: #ffffff;
            margin-bottom: 8px;
            font-size: 15px;
        }
        input, textarea {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 6px;
            background: #0f3460;
            color: white;
            font-size: 15px;
        }
        input:focus, textarea:focus { outline: 2px solid #f39c12; }
        textarea { min-height: 100px; resize: none; }
        .ayuda {
            color: #f39c12;
            font-size: 12px;
            margin-top: 6px;
        }
        .botones {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        .btn-guardar {
            flex: 1;
            background: #f39c12;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-guardar:hover { background: #d68910; }
        .btn-cancelar {
            flex: 1;
            background: #555555;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-cancelar:hover { background: #444444; }
    </style>
</head>
<body>

    <a href="../SvListaMotos" class="btn-volver">← Volver al Panel</a>

    <%
        Moto moto = (Moto) request.getAttribute("moto");
        if (moto == null) {
            response.sendRedirect("../SvListaMotos");
            return;
        }
    %>

    <div class="form-container">
        <div class="form-card">
            <h2>✏️ Editar Moto / Categoría</h2>
            
            <form action="../SvMoto" method="post">
                <input type="hidden" name="accion" value="actualizar">
                <input type="hidden" name="id" value="<%= moto.getId() %>">
                
                <div class="campo">
                    <label>Nombre de la Moto:</label>
                    <input type="text" name="nombre" value="<%= moto.getNombre() %>" required>
                </div>
                
                <div class="campo">
                    <label>Descripción:</label>
                    <textarea name="descripcion"><%= moto.getDescripcion() != null ? moto.getDescripcion() : "" %></textarea>
                </div>
                
                <div class="campo">
                    <label>Nombre del archivo de imagen:</label>
                    <input type="text" name="imagenUrl" value="<%= moto.getImagenUrl() != null ? moto.getImagenUrl() : "" %>">
                    <p class="ayuda">📌 Coloca la imagen en: carpeta Web → imagenes → motos → aquí</p>
                </div>
                
                <div class="botones">
                    <button type="submit" class="btn-guardar">💾 Actualizar Moto</button>
                    <a href="../SvListaMotos" class="btn-cancelar">❌ Cancelar</a>
                </div>
            </form>
        </div>
    </div>

</body>
</html>
