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
    <title>Agregar Venta Manual - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
            padding: 40px;
        }
        .container { max-width: 650px; margin: 0 auto; }
        .back-btn {
            display: inline-block;
            background: #e94560;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            margin-bottom: 30px;
        }
        h1 { color: #e94560; margin-bottom: 30px; text-align: center; }
        .form-card {
            background: rgba(255,255,255,0.05);
            border-radius: 12px;
            padding: 35px;
            border: 1px solid rgba(255,255,255,0.1);
        }
        label { display: block; margin-bottom: 6px; font-weight: 600; color: #ccc; }
        input, select, textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #444;
            border-radius: 6px;
            background: rgba(0,0,0,0.2);
            color: white;
            font-size: 15px;
        }
        .total {
            font-size: 22px;
            font-weight: bold;
            color: #4caf50;
            text-align: right;
            margin: 20px 0;
            padding-top: 15px;
            border-top: 1px solid rgba(255,255,255,0.1);
        }
        .btn-group { display: flex; gap: 12px; margin-top: 10px; }
        button, .btn-cancelar {
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
        }
        button { background: #4caf50; color: white; flex: 1; }
        button:hover { background: #43a047; }
        .btn-cancelar { background: #666; color: white; flex: 1; }
        .btn-cancelar:hover { background: #555; }
    </style>
</head>
<body>
    <div class="container">
        <a href="../SvAdmin" class="back-btn">← Volver al Panel</a>

        
        <div class="form-card">
            <h1>➕ Registrar Venta Manual</h1>
            
            <form action="SvVentas?accion=guardarVenta" method="post">
                <label>Nombre del Cliente:</label>
                <input type="text" name="cliente" placeholder="Nombre o razón social" required>
                
                <label>Producto / Servicio Vendido:</label>
                <textarea name="productos" placeholder="Descripción de lo vendido..." required></textarea>
                
                <label>Monto Total (S/):</label>
                <input type="number" name="total" step="0.01" min="0" placeholder="0.00" required>
                
                <label>Método de Pago:</label>
                <select name="metodoPago" required>
                    <option value="">-- Selecciona --</option>
                    <option value="Efectivo">Efectivo</option>
                    <option value="Tarjeta">Tarjeta</option>
                    <option value="Transferencia">Transferencia</option>
                    <option value="Yape/Plin">Yape / Plin</option>
                </select>
                
                <label>Observaciones:</label>
                <textarea name="observaciones" placeholder="Notas adicionales (opcional)..."></textarea>
                
                <div class="total">Total: S/ 0.00</div>
                
                <div class="btn-group">
                    <button type="submit">✅ Registrar Venta</button>
                    <a href="panelAdmin.jsp" class="btn-cancelar">❌ Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
