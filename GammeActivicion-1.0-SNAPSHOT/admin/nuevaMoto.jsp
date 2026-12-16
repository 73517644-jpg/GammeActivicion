<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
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
    <title>Agregar Moto / Categoría</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            padding: 40px;
        }
        .volver-btn {
            background: #e63946;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 6px;
            display: inline-block;
            margin-bottom: 40px;
            font-weight: bold;
        }
        .card {
            background: #16213e;
            border: 2px solid #e63946;
            border-radius: 12px;
            padding: 35px;
            max-width: 520px;
            margin: 0 auto;
        }
        h2 {
            color: #e63946;
            text-align: center;
            margin-bottom: 30px;
            font-size: 22px;
        }
        label {
            display: block;
            color: white;
            margin: 20px 0 8px;
            font-size: 15px;
        }
        input[type="text"], textarea {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 4px;
            background: #0f3460;
            color: #ccc;
            font-size: 15px;
        }
        textarea {
            height: 100px;
            resize: none;
        }
        
        /* 🔴 Botón de seleccionar archivo */
        .file-container {
            margin-top: 8px;
        }
        .file-row {
            display: flex;
            align-items: center;
        }
        .file-btn {
            background: #e63946;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 14px;
            font-weight: bold;
            border-radius: 4px 0 0 4px;
            cursor: pointer;
        }
        .file-name {
            background: #0f3460;
            color: #90ee90;
            padding: 10px 15px;
            flex: 1;
            border-radius: 0 4px 4px 0;
            font-size: 14px;
        }
        input[type="file"] {
            display: none;
        }
        .format-info {
            color: #888;
            font-size: 12px;
            margin-top: 8px;
        }
        .preview-label {
            margin-top: 15px;
        }
        .preview-box {
            width: 100%;
            height: 180px;
            background: #0f3460;
            border: 2px solid #e63946;
            border-radius: 6px;
            margin-top: 8px;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }
        .preview-box img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }
        .preview-box span {
            color: #666;
        }
        .botones {
            display: flex;
            gap: 15px;
            margin-top: 25px;
        }
        .btn-guardar {
            flex: 1;
            background: #28a745;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 4px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-cancelar {
            flex: 1;
            background: #6c757d;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 4px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }
    </style>
</head>
<body>

    <a href="../SvAdmin" class="volver-btn">← Volver al Panel</a>

    <div class="card">
        <h2>🏍️ Agregar Moto / Categoría</h2>
        
        <form action="../SvGuardarMoto" method="post" enctype="multipart/form-data">
            <label>Nombre de la Moto:</label>
            <input type="text" name="nombre" placeholder="Ej: Sumo GL 150" required>
            
            <label>Descripción:</label>
            <textarea name="descripcion" placeholder="Ej: Moto todo terreno" required></textarea>
            
            <label>Imagen de la Moto (desde tu PC):</label>
            <div class="file-container">
                <div class="file-row">
                    <button type="button" class="file-btn" onclick="document.getElementById('archivoImagen').click()">Seleccionar archivo</button>
                    <span class="file-name" id="nombreArchivo">Ningún archivo seleccionado</span>
                </div>
                <input type="file" id="archivoImagen" name="imagen" accept="image/*" onchange="mostrarNombre(this)">
                <p class="format-info">Formatos permitidos: JPG, PNG, GIF, WEBP</p>
            </div>
            
            <label class="preview-label">Vista previa:</label>
            <div class="preview-box" id="vistaPrevia">
                <span>Sin imagen</span>
            </div>
            
            <div class="botones">
                <button type="submit" class="btn-guardar">✅ Guardar Moto</button>
                <button type="button" class="btn-cancelar" onclick="window.location.href='../SvAdmin'">❌ Cancelar</button>
            </div>
        </form>
    </div>

<script>
function mostrarNombre(input) {
    const nombreSpan = document.getElementById('nombreArchivo');
    const vistaPrevia = document.getElementById('vistaPrevia');
    
    if (input.files && input.files[0]) {
        const archivo = input.files[0];
        nombreSpan.textContent = archivo.name;
        
        const lector = new FileReader();
        lector.onload = function(e) {
            vistaPrevia.innerHTML = '<img src="' + e.target.result + '" alt="Vista previa">';
        };
        lector.readAsDataURL(archivo);
    } else {
        nombreSpan.textContent = 'Ningún archivo seleccionado';
        vistaPrevia.innerHTML = '<span>Sin imagen</span>';
    }
}
</script>

</body>
</html>
