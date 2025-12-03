
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Clases.Evento"%>
<%@page import="java.util.List"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.text.NumberFormat"%>
<%@page import="java.util.Locale"%>

<%
    DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
    
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(new Locale("en", "US")); 
    
    List<Evento> listEvent = (List<Evento>) request.getAttribute("listEvent");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Administración de Eventos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body {
            background-color: #f8f9fa;
        }
        .header-admin {
            background-color: #007bff; 
            color: white;
            padding: 10px 0;
            margin-bottom: 20px;
            border-radius: .3rem;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
        }
    </style>
</head>
<body>
    <div class="container mt-5">
        
        <div class="d-flex justify-content-between align-items-center header-admin px-4">
            <h1 class="h3 m-0">
                <i class="bi bi-calendar-check-fill me-2"></i> Administrar Eventos
            </h1>
            <a href="<%= request.getContextPath() %>/CerrarSesion" class="btn btn-warning btn-sm">
                <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
            </a>
        </div>

        <div class="mb-4">
            <a href="<%= request.getContextPath() %>/admin/eventos?action=new" class="btn btn-success btn-lg shadow-sm">
                <i class="bi bi-plus-circle-fill"></i> Agregar Nuevo Evento
            </a>
        </div>

        <div class="table-responsive">
            <table class="table table-striped table-hover align-middle shadow-sm">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Fecha</th>
                        <th>Ubicación</th>
                        <th>Precio</th>
                        <th>Total</th>
                        <th>Disponibles</th>
                        <th class="text-center">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%  
                        if (listEvent != null && !listEvent.isEmpty()) {
                            for (Evento evento : listEvent) {
                    %>
                    <tr>
                        <td class="fw-bold"><%= evento.getId() %></td>
                        <td><%= evento.getNombre() %></td>
                        <td><%= evento.getFecha().format(dtf) %></td>
                        <td><%= evento.getUbicacion() %></td>
                        
                        <td class="text-success fw-bold"><%= currencyFormat.format(evento.getPrecio()) %></td>
                        
                        <td><%= evento.getEntradasTotales() %></td>
                        <td>
                            <span class="badge bg-primary rounded-pill"><%= evento.getEntradasDisponibles() %></span>
                        </td>
                        <td class="text-center">
                            <a href="<%= request.getContextPath() %>/admin/eventos?action=edit&id=<%= evento.getId() %>" 
                               class="btn btn-info btn-sm text-white me-2" title="Editar Evento">
                                <i class="bi bi-pencil-square"></i> Editar
                            </a>
                            <a href="<%= request.getContextPath() %>/admin/eventos?action=delete&id=<%= evento.getId() %>" 
                               class="btn btn-danger btn-sm" title="Eliminar Evento"
                               onclick="return confirm('¿Está seguro de que desea eliminar el evento <%= evento.getNombre() %>?');">
                                <i class="bi bi-trash-fill"></i> Eliminar
                            </a>
                        </td>
                    </tr>
                    <%  
                            }   
                        } else {    
                    %>
                        <tr>
                            <td colspan="8" class="text-center p-4">
                                <i class="bi bi-info-circle-fill me-2"></i> No hay eventos registrados en el sistema
                            </td>
                        </tr>
                    <%
                        }   
                    %>
                </tbody>
            </table>
        </div>
        
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
