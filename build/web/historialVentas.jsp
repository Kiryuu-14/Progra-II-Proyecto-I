<%-- 
    Document   : historialVentas
    Created on : 30 nov 2025, 3:52:16 p.m.
    Author     : Josué
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Clases.Venta"%>
<%@page import="Clases.Usuario"%> 
<%@page import="Clases.Evento"%> 
<%@page import="java.util.List"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.util.Locale"%>
<%@page import="java.time.LocalDateTime"%> 
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Historial de Compras</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <style>
            :root {
                --bs-blue-dark: #1f618d; 
                --bs-teal-accent: #48c9b0;
                --bs-teal-button: #38b4aa; 
                --bs-light-blue: #3498db;
            }

            .navbar-custom {
                background-color: var(--bs-blue-dark) !important;
                border-bottom: 3px solid var(--bs-teal-accent);
            }
            .navbar-brand {
                font-weight: bold;
                color: var(--bs-teal-accent) !important;
                text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
            }
            .nav-link:hover {
                color: var(--bs-teal-accent) !important;
            }

            .h1-custom {
                color: var(--bs-blue-dark);
                font-weight: 700;
            }

            .btn-outline-primary-custom {
                color: var(--bs-blue-dark);
                border-color: var(--bs-blue-dark);
                transition: all 0.3s;
            }
            .btn-outline-primary-custom:hover {
                background-color: var(--bs-blue-dark);
                color: white;
            }

            .table-hover > tbody > tr:hover > * {
                background-color: #e8f6f5; 
            }
            .table-custom thead {
                background-color: var(--bs-light-blue) !important; 
                color: white;
            }
            .table-custom th {
                border-bottom: 3px solid var(--bs-teal-accent);
            }

            .badge-primary-custom {
                background-color: var(--bs-blue-dark) !important;
            }
            .badge-info-custom {
                background-color: var(--bs-teal-accent) !important;
            }

            .text-success-custom {
                color: #27ae60 !important;
                font-size: 1.1rem;
            }

            .modal-header-info {
                background-color: var(--bs-teal-button); 
                color: white;
                border-bottom: none;
            }
            .btn-info-custom {
                background-color: var(--bs-teal-button);
                border-color: var(--bs-teal-button);
                color: white !important;
                font-weight: bold;
            }
            .btn-info-custom:hover {
                background-color: var(--bs-teal-accent);
                border-color: var(--bs-teal-accent);
            }

            .alert-success {
                background-color: #d4edda;
                color: #155724;
                border-color: #c3e6cb;
            }
            .alert-warning {
                background-color: #fff3cd;
                color: #856404;
                border-color: #ffeeba;
            }
            .alert-info {
                background-color: #d1ecf1;
                color: #0c5460;
                border-color: #bee5eb;
            }
            .alert-secondary {
                background-color: #e2e3e5;
                color: #383d41;
                border-color: #d6d8db;
            }
        </style>
    </head>
    <body>

        <%
            Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");

            List<Venta> historialVentas = (List<Venta>) request.getAttribute("historialVentas");

            DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd MMMM yyyy HH:mm", new Locale("es", "ES"));
            String errorMsg = (String) request.getAttribute("error");
            String successMsg = request.getParameter("msg");
        %>

        <nav class="navbar navbar-expand-lg navbar-custom">
            <div class="container-fluid">
                <a class="navbar-brand" href="<%= request.getContextPath()%>/usuario/eventos">Boletería</a>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <span class="nav-link text-white">Bienvenido, <%= usuarioLogueado != null ? usuarioLogueado.getNombre() : "Invitado"%></span>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="<%= request.getContextPath()%>/CerrarSesion">Cerrar Sesión</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-5">
            <h1 class="mb-4 h1-custom"><i class="bi bi-receipt"></i> Mi Historial de Compras</h1>

            <a href="<%= request.getContextPath()%>/usuario/eventos" class="btn btn-outline-primary-custom mb-4 rounded-pill">
                <i class="bi bi-arrow-left-circle"></i> Volver a la Lista de Eventos
            </a>

            <%
                if ("CompraExitosa".equals(successMsg)) {
                  
            %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill"></i> La compra fue realizada con éxito!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                } else if ("EliminacionExitosa".equals(successMsg)) {
              
            %>
            <div class="alert alert-warning alert-dismissible fade show" role="alert">
                <i class="bi bi-trash-fill"></i> Se ha cancelado su compra!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                } else if ("ModificacionExitosa".equals(successMsg)) {
              
            %>
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                <i class="bi bi-pencil-square"></i> ha modificado su compra!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                } else if ("SinCambios".equals(successMsg)) {
            
            %>
            <div class="alert alert-secondary alert-dismissible fade show" role="alert">
                <i class="bi bi-info-circle"></i> No se realizaron cambios en la compra
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <%
                }
                
                if (errorMsg != null) {
            %>
            <div class="alert alert-danger" role="alert">
                <i class="bi bi-x-octagon-fill"></i> Error: <%= errorMsg%>
            </div>
            <% } %>

            <% if (historialVentas != null && !historialVentas.isEmpty()) { %>
            <div class="table-responsive">
                <table class="table table-custom table-hover align-middle shadow-lg rounded overflow-hidden">
                    <thead class="table-custom">
                        <tr>
                            <th>Código de confirmación</th>
                            <th>Evento</th>
                            <th>Ubicación</th>
                            <th>Fecha Evento</th>
                            <th>Cantidad</th>
                            <th>Precio Total</th>
                            <th>Fecha Compra</th>
                            <th>Acciones</th> 
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (Venta venta : historialVentas) {
                                Evento evento = venta.getEventoAsociado();
                        %>
                        <tr>
                            <td><span class="badge badge-primary-custom fs-6"><%= venta.codigoConfirmacion%></span></td> 

                            <td class="fw-bold"><%= evento != null ? evento.getNombre() : "Evento Eliminado"%></td>

                            <td><%= evento != null ? evento.getUbicacion() : "N/A"%></td>

                            <td><%= evento != null ? evento.getFecha().format(dtf) : "N/A"%></td> 

                            <td><span class="badge badge-info-custom text-white"><%= venta.getCantidad()%></span></td>

                            <td class="fw-bold text-success-custom">$<%= String.format("%,.2f", venta.getPrecioTotal())%></td>

                            <td><%= venta.getFechaVenta().format(dtf)%></td> 

                            <td>
                                <%
                                    boolean esModificable = evento != null && (evento.getFecha() == null || evento.getFecha().isAfter(LocalDateTime.now()));

                                    if (esModificable) {
                                %>
                                <button type="button" class="btn btn-sm btn-info-custom me-2"
                                        data-bs-toggle="modal" 
                                        data-bs-target="#modificarModal_<%= venta.getId()%>">
                                    <i class="bi bi-pencil-square"></i> Modificar
                                </button>

                                <form action="<%= request.getContextPath()%>/usuario/eliminarVenta" method="POST"
                                      onsubmit="return confirm('Desea confirmar la cancelación de esta compra (ID #<%= venta.getId()%>)? Las entradas serán devueltas al stock del evento')"
                                      class="d-inline">
                                    <input type="hidden" name="idVenta" value="<%= venta.getId()%>">
                                    <button type="submit" class="btn btn-sm btn-danger" title="Cancelar Compra">
                                        <i class="bi bi-trash"></i> Cancelar
                                    </button>
                                </form>

                                <% } else { %>
                                <span class="badge bg-secondary">Finalizado</span>
                                <% } %>
                            </td>
                        </tr>
                        <% if (esModificable) {%>
                        <!-- Modal para Modificar Cantidad (Se mantiene el estilo Teal) -->
                    <div class="modal fade" id="modificarModal_<%= venta.getId()%>" tabindex="-1" aria-labelledby="modificarModalLabel" aria-hidden="true">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header modal-header-info">
                                    <h5 class="modal-title" id="modificarModalLabel"><i class="bi bi-pencil-square"></i> Modificar Cantidad</h5>
                                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                </div>
                                <form action="<%= request.getContextPath()%>/usuario/modificarVenta" method="POST">
                                    <div class="modal-body">
                                        <p>Evento: <strong><%= evento.getNombre()%></strong></p>
                                        <p>Precio por unidad: <strong>$<%= String.format("%,.2f", evento.getPrecio())%></strong></p>
                                        <p class="text-muted">Cantidad comprada: <%= venta.getCantidad()%> | Stock actual del evento: <%= evento.getEntradasDisponibles()%></p>

                                        <input type="hidden" name="idVenta" value="<%= venta.getId()%>">
                                        <input type="hidden" name="idEvento" value="<%= venta.getIdEvento()%>">
                                        <input type="hidden" name="precioBase" value="<%= evento.getPrecio()%>">
                                        <input type="hidden" name="cantidadAnterior" value="<%= venta.getCantidad()%>">
                                        <input type="hidden" name="maxEntradas" value="<%= evento.getEntradasDisponibles() + venta.getCantidad()%>">

                                        <div class="mb-3">
                                            <label for="nuevaCantidad" class="form-label">Nueva Cantidad de Entradas:</label>
                                            <input type="number" class="form-control" id="nuevaCantidad" name="nuevaCantidad" 
                                                   min="1" 
                                                   max="<%= evento.getEntradasDisponibles() + venta.getCantidad()%>" 
                                                   value="<%= venta.getCantidad()%>" 
                                                   required>
                                        </div>

                                        <div class="alert alert-warning mt-3" role="alert">
                                            El nuevo total será calculado y validado por el sistema.
                                        </div>

                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                                        <button type="submit" class="btn btn-info-custom">Guardar Cambios</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                    <% } %>
                    <% } %>
                    </tbody>
                </table>
            </div>
            <% } else {%>
            <div class="alert alert-info text-center mt-5" role="alert">
                <h4 class="alert-heading">No se han registrado reservas</h4>
                <p>Historial de reservas vacío <a href="<%= request.getContextPath()%>/usuario/eventos" class="alert-link">Ir a eventos disponibles!</a></p>
            </div>
            <% }%>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
