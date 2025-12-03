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
import Clases.Usuario;
import Clases.validarEvento;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author Josué
 */
@WebServlet(name = "verificarCompraServlet", urlPatterns = {"/usuario/revisar"})
public class RevisarCompraServlet extends HttpServlet {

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
            HttpSession session = request.getSession(false);
            Usuario usuarioLogueado = (session != null) ? (Usuario) session.getAttribute("usuarioLogueado") : null;

            if (usuarioLogueado == null) {
                response.sendRedirect(request.getContextPath() + "/LoginServlet");
                return;
            }

            int idEvento = 0;
            int cantidad = 0;
            try {
                idEvento = Integer.parseInt(request.getParameter("idEvento"));
                cantidad = Integer.parseInt(request.getParameter("cantidad"));
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/usuario/eventos?error=ParametrosInvalidos");
                return;
            }

            Evento evento = eventDAO.buscarID(idEvento);

            if (evento == null || cantidad <= 0 || cantidad > evento.getEntradasDisponibles()) {
                response.sendRedirect(request.getContextPath() + "/usuario/eventos?error=StockInsuficiente");
                return;
            }

            double precioTotal = evento.getPrecio() * cantidad;

            request.setAttribute("evento", evento);
            request.setAttribute("cantidad", cantidad);
            request.setAttribute("precioTotal", precioTotal);
            
            request.getRequestDispatcher("/confirmarCompra.jsp").forward(request, response);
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
