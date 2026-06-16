package com.edutech.modelo;

/**
 * Cliente.java — Modelo de entidad Cliente
 * Estudiante : Gabriel Chiu | Carnet: 2026118
 */
public class Cliente {

    private int    idCliente;
    private String nombre;
    private String correo;
    private String telefono;
    private String direccion;

    public Cliente() {}

    public Cliente(int idCliente, String nombre, String correo,
                   String telefono, String direccion) {
        this.idCliente = idCliente;
        this.nombre    = nombre;
        this.correo    = correo;
        this.telefono  = telefono;
        this.direccion = direccion;
    }

    public int    getIdCliente()         { return idCliente; }
    public void   setIdCliente(int v)    { this.idCliente = v; }

    public String getNombre()            { return nombre; }
    public void   setNombre(String v)    { this.nombre = v; }

    public String getCorreo()            { return correo; }
    public void   setCorreo(String v)    { this.correo = v; }

    public String getTelefono()          { return telefono; }
    public void   setTelefono(String v)  { this.telefono = v; }

    public String getDireccion()         { return direccion; }
    public void   setDireccion(String v) { this.direccion = v; }

    @Override
    public String toString() {
        return "[" + idCliente + "] " + nombre + " – " + correo;
    }
}
