/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import Clases.Evento;
import Clases.Usuario;
import Clases.Venta;
import Clases.validarEvento;
import Clases.validarVenta;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.PrintWriter;

/**
 *
 * @author Josué
 */
@WebServlet(name = "CompraEntradasServlet", urlPatterns = {"/usuario/comprar"})
public class CompraEntradasServlet extends HttpServlet {

    public final validarEvento eventDAO = new validarEvento();
    public final validarVenta ventaDAO = new validarVenta();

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
         {
            /* TODO output your page here. You may use following sample code. */

            HttpSession session = request.getSession(false);
            Usuario usuarioLogueado = null;

            if (session != null) {
                usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");
            }

            if (usuarioLogueado == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }

            String idEventoStr = request.getParameter("idEvento");
            String cantidadStr = request.getParameter("cantidad");

            if (idEventoStr == null || cantidadStr == null) {
                response.sendRedirect(request.getContextPath() + "/usuario/eventos");
                return;
            }

            try {
                int idEvento = Integer.parseInt(idEventoStr);
                int cantidad = Integer.parseInt(cantidadStr);

                Evento evento = eventDAO.buscarID(idEvento);

                if (evento == null || evento.getEntradasDisponibles() < cantidad || cantidad <= 0) {
                    session.setAttribute("mensajeError", "Compra inválida. El evento no está diponible o no hay entradas suficientes");
                    response.sendRedirect(request.getContextPath() + "/usuario/eventos");
                    return;
                }

                double precioTotal = cantidad * evento.getPrecio();

                Venta venta = new Venta();
                venta.setIdUsuario(usuarioLogueado.getId());
                venta.setIdEvento(idEvento);
                venta.setCantidad(cantidad);
                venta.setPrecioTotal(precioTotal);

                ventaDAO.registrarVentaYActualizarEntradas(venta);
                String codigoConfirmacion = venta.getCodigoConfirmacion();

                String mensaje = "Compra realizada con éxito! Total: $"
                        + String.format("%.2f", precioTotal)
                        + " Código de Confirmación: " + codigoConfirmacion;

                session.setAttribute("mensajeExito", mensaje);

                response.sendRedirect(request.getContextPath() + "/usuario/eventos");

            } catch (NumberFormatException e) {
                session.setAttribute("mensajeError", "Error en la cantidad o ID del evento");
                response.sendRedirect(request.getContextPath() + "/usuario/eventos");
            } catch (RuntimeException e) {

                System.err.println("Error de transacción: " + e.getMessage());
                session.setAttribute("mensajeError", "Error del sistema al procesar la compra. Intente de nuevo.");
                response.sendRedirect(request.getContextPath() + "/usuario/eventos");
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
