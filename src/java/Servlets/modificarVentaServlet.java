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
import Clases.validarVenta;
import Clases.validarEvento;
import Clases.Evento;

/**
 *
 * @author Josué
 */
@WebServlet(name = "modificarVentaServlet", urlPatterns = {"/usuario/modificarVenta"})
public class modificarVentaServlet extends HttpServlet {

    public final validarVenta ventaDAO = new validarVenta();
    public final validarEvento eventDAO = new validarEvento();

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
            /* TODO output your page here. You may use following sample code. */
            int idVenta = Integer.parseInt(request.getParameter("idVenta"));
            int idEvento = Integer.parseInt(request.getParameter("idEvento"));
            double precioBase = Double.parseDouble(request.getParameter("precioBase"));
            int cantidadAnterior = Integer.parseInt(request.getParameter("cantidadAnterior"));
            int maxEntradas = Integer.parseInt(request.getParameter("maxEntradas"));

            int nuevaCantidad = 0;
            try {
                nuevaCantidad = Integer.parseInt(request.getParameter("nuevaCantidad"));
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/usuario/historial?error=Cantidad%20inválida.");
                return;
            }

            if (nuevaCantidad < 1) {
                response.sendRedirect(request.getContextPath() + "/usuario/historial?error=La%20cantidad%20mínima%20es%201.");
                return;
            }

            if (nuevaCantidad > maxEntradas) {
                response.sendRedirect(request.getContextPath() + "/usuario/historial?error=No%20hay%20suficiente%20stock%20para%20esa%20cantidad.");
                return;
            }

            if (nuevaCantidad == cantidadAnterior) {
                response.sendRedirect(request.getContextPath() + "/usuario/historial?msg=SinCambios");
                return;
            }

            int diferenciaStock = cantidadAnterior - nuevaCantidad;

            double nuevoPrecioTotal = nuevaCantidad * precioBase;

            try {
                Evento evento = eventDAO.buscarID(idEvento);
                if (evento == null) {
                    throw new Exception("El evento no existe");
                }

                int stockDisponible = evento.getEntradasDisponibles();

                if (diferenciaStock < 0) {
                    int entradasAdicionalesRequeridas = Math.abs(diferenciaStock);

                    if (stockDisponible < entradasAdicionalesRequeridas) {
                        response.sendRedirect(request.getContextPath() + "/usuario/historial?error=Stock%20agotado%20para%20la%20cantidad%20solicitada.");
                        return;
                    }
                }
                ventaDAO.modificarVentaYActualizarEntradas(idVenta, nuevaCantidad, nuevoPrecioTotal, diferenciaStock, idEvento);

                response.sendRedirect(request.getContextPath() + "/usuario/historial?msg=ModificacionExitosa");

            } catch (Exception e) {
                String error = "Error%20al%20modificar%20la%20venta:%20" + e.getMessage().replaceAll(" ", "%20");
                response.sendRedirect(request.getContextPath() + "/usuario/historial?error=" + error);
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
