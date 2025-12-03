<%-- 
    Document   : eventosUsuario
    Created on : 26 nov 2025, 11:42:56 p.m.
    Author     : Josué
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Clases.Evento"%>
<%@page import="Clases.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.util.Locale"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Eventos Disponibles</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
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


            h1 {
                color: var(--bs-blue-dark);
                font-weight: 700;
                border-bottom: 3px solid var(--bs-teal);
                padding-bottom: 10px;
            }

            .card {
                border-radius: 0.75rem;
                border: 1px solid rgba(0, 0, 0, 0.1);
                transition: transform 0.2s, box-shadow 0.2s;
            }
            .card:hover {
                transform: translateY(-5px); 
                box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15) !important;
            }
            .card-title {
                color: var(--bs-blue-dark);
                font-weight: 600;
            }
            .card-text {
                font-size: 0.95rem;
            }
            .card-text i {
                color: var(--bs-teal-button);
                margin-right: 5px;
            }

            .btn-comprar {
                background-color: var(--bs-teal-button);
                border-color: var(--bs-teal-button);
                font-weight: bold;
                transition: background-color 0.3s ease;
            }
            .btn-comprar:hover {
                background-color: var(--bs-teal);
                border-color: var(--bs-teal);
            }
            .input-group-text {
                background-color: var(--bs-blue-dark);
                color: white;
            }

            .alert-success {
                background-color: #e6f7f0; 
                border-color: #38b4aa;
                color: #1f618d; 
                font-weight: 500;
            }
            .alert-danger {
                font-weight: 500;
            }
        </style>
    </head>
    <body>

        <%
            Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");
            List<Evento> listaEventos = (List<Evento>) request.getAttribute("listaEventos");

            DateTimeFormatter dtf = DateTimeFormatter.ofPattern("EEEE, dd MMMM yyyy HH:mm", new Locale("es", "ES"));
        %>

        <nav class="navbar navbar-expand-lg navbar-custom">
            <div class="container-fluid">
                <a class="navbar-brand" href="<%= request.getContextPath()%>/usuario/eventos">Boletería</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="<%= request.getContextPath()%>/usuario/historial">Mis Reservaciones</a>
                        </li>
                        <li class="nav-item">
                            <span class="nav-link text-white me-2">Bienvenido, <%= usuarioLogueado != null ? usuarioLogueado.getNombre() : "Usuario"%></span>
                        </li>
                        <li class="nav-item">
                            <a href="<%= request.getContextPath()%>/CerrarSesion" class="btn btn-logout">Cerrar Sesión</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5">
            <h1 class="mb-4">🎟️ Eventos Disponibles</h1>

            <%
                String mensajeExito = (String) session.getAttribute("mensajeExito");
                String mensajeError = (String) session.getAttribute("mensajeError"); 

                if (mensajeExito != null) {
            %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <%= mensajeExito%>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                session.removeAttribute("mensajeExito"); 
            } else if (mensajeError != null) {
            %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <%= mensajeError%>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                    session.removeAttribute("mensajeError"); 
                }
            %>

            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">

                <%
                    if (listaEventos != null && !listaEventos.isEmpty()) {
                        for (Evento evento : listaEventos) {
                %>

                <div class="col">
                    <div class="card h-100 shadow">
                        <img src="<%= evento.getFoto()%>" class="card-img-top" alt="Imagen del Evento" style="height: 200px; object-fit: cover; border-top-left-radius: 0.75rem; border-top-right-radius: 0.75rem;">
                        <div class="card-body">
                            <h5 class="card-title"><%= evento.getNombre()%></h5>
                            <p class="card-text">
                                <i class="bi bi-calendar-event"></i> Fecha: <%= evento.getFecha().format(dtf)%>
                                <br>
                                <i class="bi bi-geo-alt"></i> Ubicación: <%= evento.getUbicacion()%>
                                <br>
                                <i class="bi bi-cash"></i> Precio: $<%= String.format("%,.2f", evento.getPrecio())%>
                            </p>
                        </div>
                        <div class="card-footer text-center">
                            <%
                                if (evento.getEntradasDisponibles() > 0) {
                            %>
                            <p class="text-success fw-bold mb-2">Entradas Disponibles: <%= evento.getEntradasDisponibles()%></p>

                            <form action="<%= request.getContextPath()%>/usuario/revisar" method="GET">
                                <input type="hidden" name="idEvento" value="<%= evento.getId()%>">

                                <div class="input-group mb-2">
                                    <span class="input-group-text">Cant.</span>
                                    <input type="number" name="cantidad" class="form-control" value="1" min="1" max="<%= evento.getEntradasDisponibles()%>" required>
                                </div>

                                <button type="submit" class="btn btn-comprar w-100">Comprar Entrada</button>
                            </form>
                            <%
                            } else {
                            %>
                            <p class="text-danger fw-bold mb-2">Agotado</p>
                            <button class="btn btn-secondary w-100" disabled>Agotado</button>
                            <%
                                }
                            %>
                        </div>
                    </div>
                </div>

                <%
                    }
                } else {
                %>

                <div class="col-12">
                    <div class="alert alert-info text-center" role="alert">
                        No hay eventos disponibles en este momento
                    </div>
                </div>

                <%
                    }
                %>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
