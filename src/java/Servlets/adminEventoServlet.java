/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Clases.Evento;
import Clases.validarEvento;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
/**
 *
 * @author Josué
 */
@WebServlet(name = "adminEventoServlet", urlPatterns = {"/adminEventoServlet", "/admin/eventos"})
public class adminEventoServlet extends HttpServlet {
    
    public final validarEvento eventDAO = new validarEvento();
    public boolean usuarioAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        Object o = session.getAttribute("usuarioLogueado");
        if (o == null) return false;
        return "administrador".equals(((Clases.Usuario)o).getRol());
    }
    

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
             if (!usuarioAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
             
        
             String action = request.getParameter("action");
             if (action == null) action = "list";
 
             switch (action) {
                 case "edit":
                     String idEditStr = request.getParameter("id");
                     if (idEditStr == null || idEditStr.isBlank()) {
                         response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Se requiere un ID para editar");
                         return;
                     }
                     try {
                         int idEdit = Integer.parseInt(idEditStr);
                         request.setAttribute("evento", eventDAO.buscarID(idEdit));
                         request.getRequestDispatcher("/eventosAdminForm.jsp")
                                 .forward(request, response);

                     } catch (NumberFormatException e) {
                         response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID de evento no válido");
                     }
                     break;

                 case "new":
               
                     request.getRequestDispatcher("/eventosAdminForm.jsp")
                             .forward(request, response);
                     break; 
                 case "delete":
                     int idDel = Integer.parseInt(request.getParameter("id"));
                     eventDAO.delete(idDel);
                     response.sendRedirect(request.getContextPath() + "/admin/eventos");
                     break;
                     
                 case "insert": 
                     
                 case "update": 
                     
                     String idStr = request.getParameter("id");
                     String nombre = request.getParameter("nombre");
                     String descripcion = request.getParameter("descripcion");
                     String fecha = request.getParameter("fecha");
                     String foto = request.getParameter("foto");
                     String ubicacion = request.getParameter("ubicacion");
                     
                     
                     int entradasTotales = Integer.parseInt(request.getParameter("entradasTotales"));
                     int entradasDisponibles = Integer.parseInt(request.getParameter("entradasDisponibles"));
                     double precio = Double.parseDouble(request.getParameter("precio"));
                     
                     Evento e = new Evento();
                     if (idStr != null && !idStr.isBlank()) {
                         e.setId(Integer.parseInt(idStr));
                     }
                     e.setNombre(nombre);
                     e.setDescripcion(descripcion);
                     e.setFecha(LocalDateTime.parse(fecha));
                     e.setFoto(foto);
                     e.setUbicacion(ubicacion);
                     e.setEntradasTotales(entradasTotales);
                     e.setEntradasDisponibles(entradasDisponibles);
                     e.setPrecio(precio);
                     
                     if (e.getId() > 0) {
                         eventDAO.update(e);
                     } else {
                         eventDAO.save(e);
                     }
                     
                     response.sendRedirect(request.getContextPath() + "/admin/eventos");
                     break; 
                     
                 default: 
                     request.setAttribute("listEvent", eventDAO.buscarTodos());
                     request.getRequestDispatcher("/eventosAdmin.jsp")
                             .forward(request, response);
                     break; 
             }
             
         }
           
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
