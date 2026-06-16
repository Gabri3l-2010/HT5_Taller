package com.edutech.modelo;

/**
 * Libro.java — Modelo de entidad Libro
 * Estudiante : Gabriel Chiu | Carnet: 2026118
 */
public class Libro {

    private int    idLibro;
    private String titulo;
    private String isbn;
    private String categoria;
    private String editorial;
    private double precio;
    private int    stock;
    private int    anioPublicacion;

    public Libro() {}

    public Libro(int idLibro, String titulo, String isbn,
                 String categoria, String editorial,
                 double precio, int stock, int anioPublicacion) {
        this.idLibro          = idLibro;
        this.titulo           = titulo;
        this.isbn             = isbn;
        this.categoria        = categoria;
        this.editorial        = editorial;
        this.precio           = precio;
        this.stock            = stock;
        this.anioPublicacion  = anioPublicacion;
    }

    public int    getIdLibro()          { return idLibro; }
    public void   setIdLibro(int v)     { this.idLibro = v; }

    public String getTitulo()           { return titulo; }
    public void   setTitulo(String v)   { this.titulo = v; }

    public String getIsbn()             { return isbn; }
    public void   setIsbn(String v)     { this.isbn = v; }

    public String getCategoria()        { return categoria; }
    public void   setCategoria(String v){ this.categoria = v; }

    public String getEditorial()        { return editorial; }
    public void   setEditorial(String v){ this.editorial = v; }

    public double getPrecio()           { return precio; }
    public void   setPrecio(double v)   { this.precio = v; }

    public int    getStock()            { return stock; }
    public void   setStock(int v)       { this.stock = v; }

    public int    getAnioPublicacion()      { return anioPublicacion; }
    public void   setAnioPublicacion(int v) { this.anioPublicacion = v; }

    @Override
    public String toString() {
        return "[" + idLibro + "] " + titulo + " – Q" + precio;
    }
}
