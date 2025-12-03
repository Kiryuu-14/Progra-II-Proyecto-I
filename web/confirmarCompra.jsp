<%-- 
    Document   : confirmarCompra
    Created on : 30 nov 2025, 3:43:00 p.m.
    Author     : Josué
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Clases.Evento"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.util.Locale"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Confirmar Compra</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <style>
            :root {
                --bs-blue-dark: #1f618d; 
                --bs-teal: #48c9b0; 
                --bs-teal-button: #38b4aa;
            }

            body {
                background: linear-gradient(135deg, #1f618d 0%, #3498db 50%, #48c9b0 100%); 
                min-height: 100vh;
                display: flex;
                align-items: center; 
            }

            .card-confirmacion {
                border-radius: 1rem;
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
                border: none;
            }

            .card-header-custom {
                background-color: var(--bs-blue-dark) !important; 
                color: white;
                border-top-left-radius: 1rem;
                border-top-right-radius: 1rem;
                padding: 1.5rem;
            }
            .card-header-custom h3 {
                color: white;
                font-weight: 700;
            }

            .card-title {
                color: var(--bs-teal-button);
                font-weight: 700 !important;
                border-bottom: 2px solid var(--bs-teal);
                padding-bottom: 5px;
            }

            .text-detail {
                color: #555 !important;
                font-size: 1.1rem;
            }
            .text-detail i {
                color: var(--bs-blue-dark);
                margin-right: 8px;
            }

            .alert-total {
                background-color: var(--bs-teal); 
                color: white;
                border: none;
                border-radius: 0.75rem;
            }
            .alert-total h5 {
                font-weight: 700;
            }
            .alert-total .fs-3 {
                font-size: 2rem !important;
            }

            .btn-confirmar {
                background-color: var(--bs-teal-button);
                border-color: var(--bs-teal-button);
                font-weight: bold;
                transition: background-color 0.3s ease;
            }
            .btn-confirmar:hover {
                background-color: var(--bs-teal);
                border-color: var(--bs-teal);
            }
            
            .btn-cancelar {
                background-color: #6c757d;
                border-color: #6c757d;
                font-weight: bold;
            }
            .btn-cancelar:hover {
                background-color: #5a6268;
                border-color: #545b62;
            }
        </style>
    </head>
    <body>

        <%
            Evento evento = (Evento) request.getAttribute("evento");
            Integer cantidad = (Integer) request.getAttribute("cantidad");
            Double precioTotal = (Double) request.getAttribute("precioTotal");

            DateTimeFormatter dtf = DateTimeFormatter.ofPattern("EEEE, dd MMMM yyyy HH:mm", new Locale("es", "ES"));

            String precioUnitarioStr = String.format("%,.2f", evento.getPrecio());
            String precioTotalStr = String.format("%,.2f", precioTotal);

            if (evento == null || cantidad == null || precioTotal == null) {
                response.sendRedirect(request.getContextPath() + "/usuario/eventos?error=DatosFaltantes");
                return;
            }
        %>

        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-8 col-lg-6">

                    <div class="card card-confirmacion shadow-lg">
                        <div class="card-header card-header-custom text-center">
                            <h3 class="mb-0"><i class="bi bi-cart-check-fill"></i> Confirmación de Compra</h3>
                        </div>
                        <div class="card-body p-5">
                            <h4 class="card-title mb-4"><%= evento.getNombre() %></h4>

                            <p class="text-detail mb-1"><i class="bi bi-calendar"></i> Fecha: <%= evento.getFecha().format(dtf) %></p>
                            <p class="text-detail mb-3"><i class="bi bi-geo-alt-fill"></i> **Ubicación:** <%= evento.getUbicacion() %></p>

                            <hr>

                            <p class="fs-5">Precio Unitario: <span class="fw-bold text-dark">$<%= precioUnitarioStr %></span></p>
                            <p class="fs-5">Cantidad de Entradas: <span class="fw-bold text-dark"><%= cantidad %></span></p>

                            <div class="alert alert-total mt-4 p-4 text-center">
                                <h5 class="m-0">TOTAL A PAGAR: <span class="fw-bolder fs-3">$<%= precioTotalStr %></span></h5>
                            </div>

                            <p class="text-center mt-4 text-danger">⚠️ Por favor, verifique los detalles antes de confirmar su compra</p>

                            <div class="d-flex justify-content-between mt-4">

                                <form action="<%= request.getContextPath() %>/usuario/eventos" method="GET">
                                    <button type="submit" class="btn btn-cancelar btn-lg"><i class="bi bi-x-circle"></i> Cancelar compra</button>
                                </form>

                                <form action="<%= request.getContextPath() %>/usuario/comprar" method="POST">
                                    <input type="hidden" name="idEvento" value="<%= evento.getId() %>">
                                    <input type="hidden" name="cantidad" value="<%= cantidad %>">

                                    <button type="submit" class="btn btn-confirmar btn-lg"><i class="bi bi-check-circle"></i> Confirmar compra</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>