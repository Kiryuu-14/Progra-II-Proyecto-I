/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Clases;

import DBHelper.databaseHelper;
import java.sql.*;

/**
 *
 * @author Josué
 */
public class validarUsuario {

    public static final String INSERT
            = "INSERT INTO usuarios (nombre, correo, password, rol) VALUES (?, ?, ?, ?)";
    public static final String SELECT_EMAIL
            = "SELECT * FROM usuarios WHERE correo = ?";
    public static final String SELECT_EMAIL_AND_PASS
            = "SELECT * FROM usuarios WHERE correo = ? AND password = ?";

    public boolean correoRegistrado(String correo) {
        try (Connection con = databaseHelper.getConnection(); PreparedStatement ps = con.prepareStatement(SELECT_EMAIL)) {

            ps.setString(1, correo);
            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            throw new RuntimeException("Error al buscar el correo", e);
        }
    }

    public void guardar(Usuario user) {
        try (Connection con = databaseHelper.getConnection(); PreparedStatement ps = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, user.getNombre());
            ps.setString(2, user.getCorreo());
            ps.setString(3, user.getPasswordHash());
            ps.setString(4, user.getRol());
            ps.executeUpdate();

            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) {
                user.setId(keys.getInt(1));
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al guardar el usuario", e);
        }
    }

    public Usuario login(String correo, String password) {
        try (Connection con = databaseHelper.getConnection(); PreparedStatement ps = con.prepareStatement(SELECT_EMAIL_AND_PASS)) {

            ps.setString(1, correo);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id_usuario"));
                u.setNombre(rs.getString("nombre"));
                u.setCorreo(rs.getString("correo"));
                u.setPasswordHash(rs.getString("password"));
                u.setRol(rs.getString("rol"));
                return u;
            }
            return null;

        } catch (SQLException e) {
            throw new RuntimeException("Error en el login", e);
        }
    }

}
