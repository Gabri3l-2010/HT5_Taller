package com.edutech.dao;

import com.edutech.db.Conexion;
import com.edutech.modelo.Cliente;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * ClienteDAO.java — Acceso a datos para la entidad Cliente
 * Usa el stored procedure sp_listar_cliente()
 * Estudiante : Gabriel Chiu | Carnet: 2026118
 */
public class ClienteDAO {

    public List<Cliente> listarTodos() {
        List<Cliente> lista = new ArrayList<>();
        Connection con = Conexion.getInstancia();
        if (con == null) return lista;

        try (CallableStatement cs = con.prepareCall("{call sp_listar_cliente()}");
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {
                lista.add(new Cliente(
                    rs.getInt("id_cliente"),
                    rs.getString("nombre"),
                    rs.getString("correo"),
                    rs.getString("telefono"),
                    rs.getString("direccion")
                ));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar clientes: " + e.getMessage());
        }
        return lista;
    }

    public List<Cliente> listarTodosSQL() {
        List<Cliente> lista = new ArrayList<>();
        Connection con = Conexion.getInstancia();
        if (con == null) return lista;

        String sql = "select id_cliente, nombre, correo, telefono, direccion " +
                     "from cliente order by nombre";

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(new Cliente(
                    rs.getInt("id_cliente"),
                    rs.getString("nombre"),
                    rs.getString("correo"),
                    rs.getString("telefono"),
                    rs.getString("direccion")
                ));
            }
        } catch (SQLException e) {
            System.err.println("Error SQL directo clientes: " + e.getMessage());
        }
        return lista;
    }
}
