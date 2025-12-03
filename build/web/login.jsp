<%-- 
    Document   : login
    Created on : 26 nov 2025, 10:53:23 p.m.
    Author     : Josué
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #1f618d 0%, #3498db 50%, #48c9b0 100%); 
            min-height: 100vh;
            display: flex; 
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .card {
            border-radius: 1rem;
            border: none; 
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
            background-color: #ffffff;
        }
        .btn-custom {
            background-color: #38b4aa;
            border-color: #38b4aa;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        .btn-custom:hover {
            background-color: #2c978b;
            border-color: #2c978b;
        }
        .card-title {
            color: #1f618d; 
            font-weight: 700;
        }
        .form-label {
            font-weight: 500;
            color: #34495e; 
        }
        a {
            color: #48c9b0; 
            text-decoration: none;
        }
        a:hover {
            color: #38b4aa;
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container d-flex justify-content-center align-items-center">
        <div class="card p-5 shadow" style="width: 100%; max-width: 420px;">
            <h2 class="card-title text-center mb-5">Iniciar Sesión</h2>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger text-center fw-bold small py-2">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="LoginServlet" method="POST">
                <div class="mb-3">
                    <label for="correo" class="form-label">Correo Electrónico</label>
                    <input type="email" class="form-control" id="correo" name="correo" required placeholder="tu.correo@ejemplo.com">
                </div>
                <div class="mb-4">
                    <label for="password" class="form-label">Contraseña</label>
                    <input type="password" class="form-control" id="password" name="password" required placeholder="Mínimo 8 caracteres">
                </div>
                <button type="submit" class="btn btn-custom w-100 mb-4">Ingresar</button>
            </form>
            
            <p class="text-center text-muted">¿Nuevo usuario? <a href="registro.jsp">Regístrate aquí</a></p>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>