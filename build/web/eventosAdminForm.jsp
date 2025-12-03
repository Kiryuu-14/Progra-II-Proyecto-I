<%-- 
    Document   : eventosAdminForm
    Created on : 26 nov 2025, 10:56:09 p.m.
    Author     : Josué
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Clases.Evento"%>
<%@page import="java.time.format.DateTimeFormatter"%>

<%
    Evento evento = (Evento) request.getAttribute("evento");

    String titleAction = "Crear Nuevo Evento";
    String formAction = "insert";
    String formattedFecha = "";

    if (evento != null) {
        titleAction = "Editar Evento";
        formAction = "update";

        DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
        if (evento.getFecha() != null) {
            formattedFecha = evento.getFecha().format(dtf);
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title><%= titleAction%></title> 
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h1 class="mb-4"><%= titleAction%></h1> 
            <a href="admin/eventos" class="btn btn-secondary mb-3">Volver al Listado</a>

            <form action="<%= request.getContextPath()%>/admin/eventos?action=<%= formAction%>" method="POST">

                <% if (evento != null) {%>
                <input type="hidden" name="id" value="<%= evento.getId()%>">
                <input type="hidden" name="action" value="update">
                <% } else { %>
                <input type="hidden" name="action" value="insert">
                <% }%>

                <div class="mb-3">
                    <label for="nombre" class="form-label">Nombre del Evento</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" 
                           value="<%= evento != null ? evento.getNombre() : ""%>" required>
                </div>

                <div class="mb-3">
                    <label for="descripcion" class="form-label">Descripción</label>
                    <textarea class="form-control" id="descripcion" name="descripcion" rows="3" required><%= evento != null ? evento.getDescripcion() : ""%></textarea>
                </div>

                <div class="mb-3">
                    <label for="fecha" class="form-label">Fecha y Hora</label>
                    <input type="datetime-local" class="form-control" id="fecha" name="fecha" 
                           value="<%= formattedFecha%>" required>
                </div>

                <div class="mb-3">
                    <label for="ubicacion" class="form-label">Ubicación</label>
                    <input type="text" class="form-control" id="ubicacion" name="ubicacion" 
                           value="<%= evento != null ? evento.getUbicacion() : ""%>" required>
                </div>

                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label for="precio" class="form-label">Precio ($)</label>
                        <input type="number" step="0.01" class="form-control" id="precio" name="precio" 
                               value="<%= evento != null ? evento.getPrecio() : ""%>" required>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label for="entradasTotales" class="form-label">Entradas Totales</label>
                        <input type="number" class="form-control" id="entradasTotales" name="entradasTotales" 
                               value="<%= evento != null ? evento.getEntradasTotales() : ""%>" required>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label for="entradasDisponibles" class="form-label">Entradas Disponibles</label>
                        <input type="number" class="form-control" id="entradasDisponibles" name="entradasDisponibles" 
                               value="<%= evento != null ? evento.getEntradasDisponibles() : ""%>" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="foto" class="form-label">URL de la Imagen</label>
                    <input type="text" class="form-control" id="foto" name="foto" 
                           value="<%= evento != null ? evento.getFoto() : ""%>">
                </div>

                <div class="d-flex justify-content-between mt-4">
                    <a href="<%= request.getContextPath()%>/admin/eventos" class="btn btn-secondary">
                        <i class="bi bi-x-circle-fill"></i> Cancelar
                    </a>

                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-save-fill"></i> <%= evento != null ? "Actualizar Evento" : "Guardar Evento"%>
                    </button>
                </div>

            </form>
        </div>

        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>

