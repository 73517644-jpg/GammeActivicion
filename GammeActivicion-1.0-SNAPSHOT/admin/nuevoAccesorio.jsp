<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.util.List, persistence.Accesorio, persistence.Moto" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>
        <% Accesorio editar = (Accesorio) request.getAttribute("accesorio"); %>
        <%= editar != null ? "✏️ Editar Repuesto/Accesorio" : "🔧 Agregar Repuesto / Accesorio" %>
    </title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .form-container {
            background: #16213e;
            border: 2px solid #2a2a4e;
            border-radius: 12px;
            padding: 30px;
            width: 100%;
            max-width: 500px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.4);
        }
        h2 {
            color: #e63946;
            text-align: center;
            margin-bottom: 25px;
            font-size: 22px;
        }
        label {
            display: block;
            color: #ddd;
            font-weight: bold;
            margin-bottom: 8px;
            font-size: 14px;
        }
        select, input[type="text"], input[type="number"], textarea {
            width: 100%;
            padding: 12px;
            background: #0f3460;
            border: 1px solid #2a4a7c;
            border-radius: 6px;
            color: white;
            font-size: 14px;
            margin-bottom: 18px;
        }
        select:focus, input:focus, textarea:focus {
            outline: none;
            border-color: #e63946;
        }
        textarea { resize: vertical; min-height: 100px; }
        .file-container {
            background: #0f3460;
            border: 1px solid #2a4a7c;
            border-radius: 6px;
            padding: 15px;
            margin-bottom: 10px;
        }
        .file-label {
            background: #e63946;
            color: white;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            display: inline-block;
            font-size: 13px;
            font-weight: bold;
        }
        .file-name {
            color: #aaa;
            font-size: 13px;
            margin-left: 8px;
        }
        .formatos {
            color: #666;
            font-size: 12px;
            margin-bottom: 20px;
        }
        .btn-container {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }
        .btn-guardar {
            flex: 1;
            background: #2ecc71;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-cancelar {
            flex: 1;
            background: #555;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
        }
        .btn-guardar:hover { background: #27ae60; }
        .btn-cancelar:hover { background: #444; }
        .mensaje { padding: 10px; margin-bottom: 15px; border-radius: 4px; text-align: center; }
        .error { background: #e74c3c33; color: #e74c3c; }
        .imagen-actual {
            margin: 10px 0 15px 0;
            padding: 10px;
            background: #0f3460;
            border-radius: 6px;
        }
        .imagen-actual img {
            max-width: 100px;
            max-height: 80px;
            border-radius: 4px;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <%
        Accesorio accEditar = (Accesorio) request.getAttribute("accesorio");
        List<Moto> listaMotos = (List<Moto>) request.getAttribute("listaMotos");
    %>

    <div class="form-container">
        <h2>🔧 <%= accEditar != null ? "Editar Repuesto / Accesorio" : "Agregar Repuesto / Accesorio" %></h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="mensaje error">
                <%= "formato".equals(request.getAttribute("error")) ? "❌ Formato de imagen no válido. Usa: JPG, PNG, GIF o WEBP" : "" %>
            </div>
        <% } %>

        <form action="SvAccesorio" method="post" enctype="multipart/form-data">
            <input type="hidden" name="accion" value="guardar">
            <% if (accEditar != null) { %>
                <input type="hidden" name="id" value="<%= accEditar.getId() %>">
            <% } %>

            <label for="motoId">Asignar a Moto:</label>
            <select id="motoId" name="motoId" required>
                <option value="">-- Selecciona una moto --</option>
                <% if (listaMotos != null) { %>
                    <% for (Moto m : listaMotos) { %>
                        <option value="<%= m.getId() %>"
                            <%= accEditar != null && accEditar.getMoto() != null && accEditar.getMoto().getId() == m.getId() ? "selected" : "" %>>
                            <%= m.getNombre() %>
                        </option>
                    <% } %>
                <% } %>
            </select>

            <label for="nombre">Nombre del Accesorio:</label>
            <input type="text" id="nombre" name="nombre" placeholder="Ej: Faro LED" required
                   value="<%= accEditar != null ? accEditar.getNombre() : "" %>">

            <label for="descripcion">Descripción:</label>
            <textarea id="descripcion" name="descripcion" placeholder="Detalles del producto..."><%= accEditar != null && accEditar.getDescripcion() != null ? accEditar.getDescripcion() : "" %></textarea>

            <label for="precio">Precio (S/):</label>
            <input type="number" id="precio" name="precio" step="0.01" min="0" required
                   value="<%= accEditar != null ? accEditar.getPrecio() : "" %>">

            <label for="cantidad">Cantidad a agregar:</label>
            <input type="number" id="cantidad" name="cantidad" min="1" required
                   placeholder="1"
                   value="<%= accEditar != null ? accEditar.getCantidad() : 1 %>">

            <% if (accEditar != null && accEditar.getImagenUrl() != null && !accEditar.getImagenUrl().isEmpty()) { %>
                <div class="imagen-actual">
                    <label style="color:#aaa; font-size:13px; margin-bottom:5px;">Imagen actual:</label>
                    <img src="<%= request.getContextPath() %>/<%= accEditar.getImagenUrl() %>" alt="Imagen actual">
                </div>
            <% } %>

            <label>Imagen del Accesorio (desde tu PC):</label>
            <div class="file-container">
                <label class="file-label" for="imagen">Seleccionar archivo</label>
                <span class="file-name" id="nombreArchivo">Sin archivos seleccionados</span>
                <input type="file" id="imagen" name="imagen" accept="image/*" style="display:none;" onchange="document.getElementById('nombreArchivo').textContent = this.files.length > 0 ? this.files[0].name : 'Sin archivos seleccionados'">
            </div>
            <p class="formatos">Formatos permitidos: JPG, PNG, GIF, WEBP</p>

            <div class="btn-container">
                <button type="submit" class="btn-guardar">✅ Guardar Accesorio</button>
                <a href="SvAccesorio" class="btn-cancelar">✕ Cancelar</a>
            </div>
        </form>
    </div>
</body>
</html>
