package com.edutech.dao;

import com.edutech.db.Conexion;
import com.edutech.modelo.Libro;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * LibroDAO.java — Acceso a datos para la entidad Libro
 * Usa el stored procedure sp_listar_libro()
 * Estudiante : Gabriel Chiu | Carnet: 2026118
 */
public class LibroDAO {

    /** Lista todos los libros llamando al SP. */
    public List<Libro> listarTodos() {
        List<Libro> lista = new ArrayList<>();
        Connection con = Conexion.getInstancia();
        if (con == null) return lista;

        try (CallableStatement cs = con.prepareCall("{call sp_listar_libro()}");
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {
                lista.add(new Libro(
                    rs.getInt("id_libro"),
                    rs.getString("titulo"),
                    rs.getString("isbn"),
                    rs.getString("categoria"),
                    rs.getString("editorial"),
                    rs.getDouble("precio"),
                    rs.getInt("stock"),
                    rs.getInt("anio_publicacion")
                ));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar libros: " + e.getMessage());
        }
        return lista;
    }

    /** Fallback con SQL directo si el SP no está disponible. */
    public List<Libro> listarTodosSQL() {
        List<Libro> lista = new ArrayList<>();
        Connection con = Conexion.getInstancia();
        if (con == null) return lista;

        String sql = """
            select l.id_libro, l.titulo, l.isbn,
                   c.nombre as categoria, e.nombre as editorial,
                   l.precio, l.stock, l.anio_publicacion
            from libro l
            inner join categoria c on l.id_categoria = c.id_categoria
            inner join editorial e on l.id_editorial = e.id_editorial
            order by l.titulo
            """;

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(new Libro(
                    rs.getInt("id_libro"),
                    rs.getString("titulo"),
                    rs.getString("isbn"),
                    rs.getString("categoria"),
                    rs.getString("editorial"),
                    rs.getDouble("precio"),
                    rs.getInt("stock"),
                    rs.getInt("anio_publicacion")
                ));
            }
        } catch (SQLException e) {
            System.err.println("Error SQL directo libros: " + e.getMessage());
        }
        return lista;
    }
}
