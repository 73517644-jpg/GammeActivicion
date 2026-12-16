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
    <title>Detalle de Venta - HECTOR&MOTORS</title>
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
        h1 { color: #e94560; margin-bottom: 25px; }
        
        /* Cabecera de la Venta */
        .venta-header {
            background: rgba(255,255,255,0.05);
            border-radius: 10px;
            padding: 25px;
            border: 1px solid rgba(255,255,255,0.1);
            margin-bottom: 25px;
        }
        .venta-header h2 { margin-bottom: 15px; font-size: 20px; }
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }
        .info-row:last-child { border-bottom: none; }
        
        /* Tabla de productos */
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            color: #333;
            border-radius: 8px;
            overflow: hidden;
            margin-bottom: 20px;
        }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #1976d2; color: white; font-weight: 600; }
        
        /* Total */
        .total-section {
            background: rgba(255,255,255,0.05);
            border-radius: 8px;
            padding: 20px 25px;
            text-align: right;
        }
        .total-section .subtotal { font-size: 15px; color: #aaa; margin-bottom: 5px; }
        .total-section .total { font-size: 26px; font-weight: bold; color: #4caf50; }
        
        .acciones { margin-top: 25px; display: flex; gap: 12px; justify-content: flex-end; }
        .btn {
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            border: none;
            cursor: pointer;
        }
        .btn-imprimir { background: #1976d2; color: white; }
        .btn-volver { background: #666; color: white; }
    </style>
</head>
<body>
    <div class="container">
       <a href="../SvAdmin" class="back-btn">← Volver al Panel</a>

        
        <h1>📋 Detalle de Venta #VNT-001</h1>
        
        <!-- Información General -->
        <div class="venta-header">
            <h2>Información de la Venta</h2>
            <div class="info-row">
                <span><strong>Cliente:</strong> Juan Pérez</span>
                <span><strong>Fecha:</strong> 01/12/2026</span>
            </div>
            <div class="info-row">
                <span><strong>Documento:</strong> DNI 45678901</span>
                <span><strong>Usuario:</strong> Rey@alejotarqui</span>
            </div>
            <div class="info-row">
                <span><strong>Método de Pago:</strong> Efectivo</span>
                <span><strong>Estado:</strong> ✅ Completada</span>
            </div>
        </div>
        
        <!-- Productos -->
        <table>
            <thead>
                <tr>
                    <th>Cant.</th>
                    <th>Descripción del Producto</th>
                    <th>Precio Unit.</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>1</td>
                    <td>Escape Deportivo — Yamaha YZF-R1</td>
                    <td>S/ 250.00</td>
                    <td>S/ 250.00</td>
                </tr>
                <tr>
                    <td>1</td>
                    <td>Protector de Motor</td>
                    <td>S/ 85.00</td>
                    <td>S/ 85.00</td>
                </tr>
                <tr>
                    <td>2</td>
                    <td>Espejos Retrovisores (par)</td>
                    <td>S/ 32.50</td>
                    <td>S/ 65.00</td>
                </tr>
            </tbody>
        </table>
        
        <!-- Totales -->
        <div class="total-section">
            <div class="subtotal">Subtotal: S/ 400.00</div>
            <div class="subtotal">IGV (18%): S/ 72.00</div>
            <div class="total">Total a Pagar: S/ 472.00</div>
        </div>
        
        <!-- Botones de acción -->
        <div class="acciones">
            <a href="listaVentas.jsp" class="btn btn-volver">← Volver</a>
            <button class="btn btn-imprimir" onclick="window.print()">🖨️ Imprimir</button>
        </div>
    </div>
</body>
</html>
