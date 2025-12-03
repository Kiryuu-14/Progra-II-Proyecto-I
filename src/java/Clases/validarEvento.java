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
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Josué
 */
public class validarEvento {
    

    public static final String INSERT =
        "INSERT INTO eventos (nombre, descripcion, fecha, foto, ubicacion, entradas_totales, entradas_disponibles, precio) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    public static final String UPDATE =
        "UPDATE eventos SET nombre=?, descripcion=?, fecha=?, foto=?, ubicacion=?, " +
        "entradas_totales=?, entradas_disponibles=?, precio=? WHERE id_evento=?";

    public static final String DELETE =
        "DELETE FROM eventos WHERE id_evento=?";

    public static final String SELECT_ALL =
        "SELECT * FROM eventos ORDER BY fecha ASC";

    public static final String SELECT_BY_ID =
        "SELECT * FROM eventos WHERE id_evento=?";

    public List<Evento> buscarTodos() {
        List<Evento> list = new ArrayList<>();

        try (Connection con = databaseHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRow(rs));
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al mostrar los eventos", e);
        }

        return list;
    }

    public Evento buscarID(int id) {
        try (Connection con = databaseHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapRow(rs);
            }

            return null;

        } catch (SQLException e) {
            throw new RuntimeException("Error al buscar el evento", e);
        }
    }

    public void save(Evento e) {
        try (Connection con = databaseHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {

            fillStatement(ps, e);
            ps.executeUpdate();

            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) {
                e.setId(keys.getInt(1));
            }

        } catch (SQLException ex) {
            throw new RuntimeException("Error al guardar el evento", ex);
        }
    }

    public void update(Evento e) {
        try (Connection con = databaseHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {

            fillStatement(ps, e);
            ps.setInt(9, e.getId());
            ps.executeUpdate();

        } catch (SQLException ex) {
            throw new RuntimeException("Error al actualizar el evento", ex);
        }
    }


    public void delete(int id) {
        try (Connection con = databaseHelper.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException ex) {
            throw new RuntimeException("Error al eliminar el evento", ex);
        }
    }


    public Evento mapRow(ResultSet rs) throws SQLException {
        Evento e = new Evento();
        e.setId(rs.getInt("id_evento"));
        e.setNombre(rs.getString("nombre"));
        e.setDescripcion(rs.getString("descripcion"));
        Timestamp fechaTimestamp = rs.getTimestamp("fecha");
        if (fechaTimestamp != null) {
            e.setFecha(fechaTimestamp.toLocalDateTime());
        } else {
            e.setFecha(null); 
        }
        e.setFoto(rs.getString("foto"));
        e.setUbicacion(rs.getString("ubicacion"));
        e.setEntradasTotales(rs.getInt("entradas_totales"));
        e.setEntradasDisponibles(rs.getInt("entradas_disponibles"));
        e.setPrecio(rs.getDouble("precio"));
        return e;
    }


    public void fillStatement(PreparedStatement ps, Evento e) throws SQLException {
        ps.setString(1, e.getNombre());
        ps.setString(2, e.getDescripcion());
        ps.setTimestamp(3, Timestamp.valueOf(e.getFecha()));
        ps.setString(4, e.getFoto());
        ps.setString(5, e.getUbicacion());
        ps.setInt(6, e.getEntradasTotales());
        ps.setInt(7, e.getEntradasDisponibles());
        ps.setDouble(8, e.getPrecio());
    }
        
    }
    
    
