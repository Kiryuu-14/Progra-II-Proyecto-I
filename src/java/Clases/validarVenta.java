/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Clases;

import DBHelper.databaseHelper;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 *
 * @author Josué
 */
public class validarVenta {

    public final validarEvento eventDAO = new validarEvento();

    public static final String INSERT_VENTA
            = "INSERT INTO ventas (id_usuario, id_evento, cantidad, precio_total, fecha_venta, codigo_confirmacion) "
            + "VALUES (?, ?, ?, ?, ?, ?)";

    public static final String UPDATE_ENTRADAS
            = "UPDATE eventos SET entradas_disponibles = entradas_disponibles - ? WHERE id_evento = ?";

    public static final String SELECT_BY_USER
            = "SELECT * FROM ventas WHERE id_usuario = ? ORDER BY fecha_venta DESC";

    public static final String SELECT_VENTA_BY_ID
            = "SELECT id_evento, cantidad FROM ventas WHERE id_venta = ?";

    public static final String DELETE_VENTA
            = "DELETE FROM ventas WHERE id_venta = ?";

    public static final String UPDATE_ENTRADAS_ADD
            = "UPDATE eventos SET entradas_disponibles = entradas_disponibles + ? WHERE id_evento = ?";

    public static final String UPDATE_VENTA
            = "UPDATE ventas SET cantidad = ?, precio_total = ? WHERE id_venta = ?";

    public String generarCodigoUnico() {
        return UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }

    public void registrarVentaYActualizarEntradas(Venta venta) {
        Connection con = null;
        try {
            con = databaseHelper.getConnection();
            con.setAutoCommit(false);

            String codigo = generarCodigoUnico();
            venta.setCodigoConfirmacion(codigo);

            try (PreparedStatement psVenta = con.prepareStatement(INSERT_VENTA, Statement.RETURN_GENERATED_KEYS)) {

                psVenta.setInt(1, venta.getIdUsuario());
                psVenta.setInt(2, venta.getIdEvento());
                psVenta.setInt(3, venta.getCantidad());
                psVenta.setDouble(4, venta.getPrecioTotal());
                psVenta.setTimestamp(5, Timestamp.valueOf(LocalDateTime.now()));
                psVenta.setString(6, venta.getCodigoConfirmacion());

                psVenta.executeUpdate();

                ResultSet keys = psVenta.getGeneratedKeys();
                if (keys.next()) {
                    venta.setId(keys.getInt(1));
                }
            }

            try (PreparedStatement psUpdate = con.prepareStatement(UPDATE_ENTRADAS)) {
                psUpdate.setInt(1, venta.getCantidad());
                psUpdate.setInt(2, venta.getIdEvento());

                int filasAfectadas = psUpdate.executeUpdate();

                if (filasAfectadas == 0) {
                    throw new SQLException("El evento con ID " + venta.getIdEvento() + " no fue encontrado");
                }
            }
            con.commit();

        } catch (SQLException e) {
            if (con != null) {
                try {
                    System.err.print("Transacción cancelada debido a: " + e.getMessage());
                    con.rollback();
                } catch (SQLException ex) {
                    System.err.print("Error al hacer la devolución: " + ex.getMessage());
                }
            }
            throw new RuntimeException("Error al registrar la venta", e);
        } finally {
            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (SQLException ex) {
                    System.err.print("Error al cerrar conexión: " + ex.getMessage());
                }
            }
        }
    }

    public List<Venta> buscarPorUsuario(int idUsuario) {
        List<Venta> listaVentas = new ArrayList<>();

        try (Connection con = databaseHelper.getConnection(); PreparedStatement ps = con.prepareStatement(SELECT_BY_USER)) {

            ps.setInt(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Venta v = mapRow(rs);

                    Evento evento = eventDAO.buscarID(v.getIdEvento());
                    v.setEventoAsociado(evento);

                    listaVentas.add(v);
                }
            }
        } catch (SQLException ex) {
            throw new RuntimeException("Error al ebuscar historial de ventas", ex);
        }
        return listaVentas;

    }

    public Venta mapRow(ResultSet rs) throws SQLException {
        Venta v = new Venta();
        v.setId(rs.getInt("id_venta"));
        v.setIdUsuario(rs.getInt("id_usuario"));
        v.setIdEvento(rs.getInt("id_evento"));
        v.setCantidad(rs.getInt("cantidad"));
        v.setPrecioTotal(rs.getDouble("precio_total"));
        v.setCodigoConfirmacion(rs.getString("codigo_confirmacion"));

        Timestamp ts = rs.getTimestamp("fecha_venta");
        if (ts != null) {
            v.setFechaVenta(ts.toLocalDateTime());
        } else {
            v.setFechaVenta(LocalDateTime.MIN);
        }
        return v;
    }

    public void eliminarVentaYRestaurarEntradas(int idVenta) {
        Connection con = null;
        try {
            con = databaseHelper.getConnection();
            con.setAutoCommit(false);

            int idEvento;
            int cantidad;

            try (PreparedStatement psSelect = con.prepareStatement(SELECT_VENTA_BY_ID)) {
                psSelect.setInt(1, idVenta);
                try (ResultSet rs = psSelect.executeQuery()) {
                    if (rs.next()) {
                        idEvento = rs.getInt("id_evento");
                        cantidad = rs.getInt("cantidad");
                    } else {
                        throw new SQLException("Venta con ID " + idVenta + " no encontrada.");
                    }
                }
            }

            try (PreparedStatement psDelete = con.prepareStatement(DELETE_VENTA)) {
                psDelete.setInt(1, idVenta);
                psDelete.executeUpdate();
            }

            try (PreparedStatement psUpdate = con.prepareStatement(UPDATE_ENTRADAS_ADD)) {
                psUpdate.setInt(1, cantidad);
                psUpdate.setInt(2, idEvento);
                psUpdate.executeUpdate();
            }

            con.commit();

        } catch (SQLException e) {
            if (con != null) {
                try {
                    System.err.print("Transacción de eliminación cancelada debido a: " + e.getMessage());
                    con.rollback();
                } catch (SQLException ex) {
                    System.err.print("Error al hacer la devolución: " + ex.getMessage());
                }
            }
            throw new RuntimeException("Error al eliminar la venta", e);
        }
    }

    public void modificarVentaYActualizarEntradas(int idVenta, int nuevaCantidad,
            double nuevoPrecioTotal, int diferenciaStock,
            int idEvento) {
        Connection con = null;
        try {
            con = databaseHelper.getConnection();
            con.setAutoCommit(false);

            try (PreparedStatement psUpdateVenta = con.prepareStatement(UPDATE_VENTA)) {
                psUpdateVenta.setInt(1, nuevaCantidad);
                psUpdateVenta.setDouble(2, nuevoPrecioTotal);
                psUpdateVenta.setInt(3, idVenta);

                int filasAfectadas = psUpdateVenta.executeUpdate();
                if (filasAfectadas == 0) {
                    throw new SQLException("La venta con ID " + idVenta + " no fue encontrada para actualizar");
                }
            }

            String updateStockSQL;
            int stockAjuste = Math.abs(diferenciaStock);

            if (diferenciaStock < 0) {
                updateStockSQL = UPDATE_ENTRADAS;
            } else {
                updateStockSQL = UPDATE_ENTRADAS_ADD;
            }

            try (PreparedStatement psUpdateStock = con.prepareStatement(updateStockSQL)) {
                psUpdateStock.setInt(1, stockAjuste);
                psUpdateStock.setInt(2, idEvento);
                psUpdateStock.executeUpdate();
            }

            con.commit();

        } catch (SQLException e) {
            if (con != null) {
                try {
                    System.err.print("Transacción de modificación cancelada debido a: " + e.getMessage());
                    con.rollback();
                } catch (SQLException ex) {
                    System.err.print("Error al hacer la devolución: " + ex.getMessage());
                }
            }
            throw new RuntimeException("Error al modificar la venta y actualizar entradas", e);
        } finally {
            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (SQLException ex) {
                    System.err.print("Error al cerrar conexión: " + ex.getMessage());
                }
            }

        }
    }
}
