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
    <title>Ventas Realizadas - HECTOR&MOTORS</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: white;
            padding: 40px;
        }
        .container { max-width: 1000px; margin: 0 auto; }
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
        .resumen {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        .resumen-card {
            background: rgba(255,255,255,0.05);
            padding: 20px;
            border-radius: 8px;
            border: 1px solid rgba(255,255,255,0.1);
            flex: 1;
            text-align: center;
        }
        .resumen-card h3 { font-size: 32px; color: #4caf50; margin-bottom: 5px; }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            color: #333;
            border-radius: 8px;
            overflow: hidden;
        }
        th, td { padding: 14px 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #e94560; color: white; font-weight: 600; }
        tr:hover { background: #f9f9f9; }
        .badge {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }
        .badge-efectivo { background: #e8f5e9; color: #2e7d32; }
        .badge-tarjeta { background: #e3f2fd; color: #1565c0; }
        .badge-yape { background: #fff3e0; color: #e65100; }
        .btn-detalle {
            background: #1976d2;
            color: white;
            padding: 5px 12px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 13px;
        }
        .vacio {
            text-align: center;
            padding: 40px;
            color: #888;
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="../SvAdmin" class="back-btn">← Volver al Panel</a>

        
        <h1>📊 Ventas Realizadas</h1>
        
        <div class="resumen">
            <div class="resumen-card">
                <h3>15</h3>
                <p>Total Ventas</p>
            </div>
            <div class="resumen-card">
                <h3>S/ 4,850.00</h3>
                <p>Ingresos del Mes</p>
            </div>
            <div class="resumen-card">
                <h3>8</h3>
                <p>Ventas Esta Semana</p>
            </div>
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>ID Venta</th>
                    <th>Cliente</th>
                    <th>Fecha</th>
                    <th>Total</th>
                    <th>Pago</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>#VNT-001</td>
                    <td>Juan Pérez</td>
                    <td>01/12/2026</td>
                    <td><strong>S/ 450.00</strong></td>
                    <td><span class="badge badge-efectivo">Efectivo</span></td>
                    <td><a href="detalleVentas.jsp?id=1" class="btn-detalle">Ver Detalle</a></td>
                </tr>
                <tr>
                    <td>#VNT-002</td>
                    <td>Carlos Ramírez</td>
                    <td>01/12/2026</td>
                    <td><strong>S/ 185.50</strong></td>
                    <td><span class="badge badge-yape">Yape</span></td>
                    <td><a href="detalleVentas.jsp?id=2" class="btn-detalle">Ver Detalle</a></td>
                </tr>
                <tr>
                    <td>#VNT-003</td>
                    <td>María López</td>
                    <td>30/11/2026</td>
                    <td><strong>S/ 920.00</strong></td>
                    <td><span class="badge badge-tarjeta">Tarjeta</span></td>
                    <td><a href="detalleVentas.jsp?id=3" class="btn-detalle">Ver Detalle</a></td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>
