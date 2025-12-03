<%-- 
    Document   : menuUsuario
    Created on : 26 nov 2025, 10:56:57 p.m.
    Author     : Josué
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@page import="Clases.Usuario"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mi Panel | Boletería</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --bs-blue-dark: #1f618d; 
            --bs-teal: #48c9b0;
            --bs-teal-button: #38b4aa; 
        }
        
        body {
            background-color: #f8f9fa; 
        }

        .navbar-custom {
            background-color: var(--bs-blue-dark) !important; 
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1); 
        }
        
        .navbar-brand, .nav-link {
            color: #ffffff !important;
            font-weight: 500;
        }


        .btn-logout {
            background-color: var(--bs-teal-button);
            border-color: var(--bs-teal-button);
            color: #ffffff; 
            font-weight: bold;
            transition: background-color 0.3s ease;
        }
        
        .btn-logout:hover {
            background-color: var(--bs-teal); 
            border-color: var(--bs-teal);
            color: #ffffff;
        }

        .container h3, .container h5 {
            color: var(--bs-blue-dark);
            border-bottom: 2px solid var(--bs-teal);
            padding-bottom: 5px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">**Boletería**</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a href="<%= request.getContextPath() %>/CerrarSesion" class="btn btn-logout">Cerrar Sesión</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    <div class="container mt-5">
        
        <h3>Panel de Usuario</h3>
        <% 
            Usuario usuario = (Clases.Usuario)session.getAttribute("usuarioLogueado");
            if (usuario != null) {
        %>
            <p class="lead">Bienvenido/a de nuevo, **<%= usuario.getNombre() %>**.</p>
        <% } else { %>
            <p class="lead text-danger">Error: No se encontró la sesión de usuario.</p>
        <% } %>
        <hr>
        <h5>Historial de Reservas</h5>
        <div class="alert alert-info">
        </div>
        
        </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

