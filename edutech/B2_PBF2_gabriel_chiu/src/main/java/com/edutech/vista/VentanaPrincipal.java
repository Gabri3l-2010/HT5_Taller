package com.edutech.vista;

import com.edutech.dao.ClienteDAO;
import com.edutech.dao.LibroDAO;
import com.edutech.modelo.Cliente;
import com.edutech.modelo.Libro;

import javax.swing.*;
import javax.swing.table.DefaultTableCellRenderer;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.util.List;

/**
 * VentanaPrincipal.java
 * Interfaz gráfica Swing para EduTech – Sistema de Venta de Libros
 * Muestra catálogo de libros y listado de clientes conectado a edutech_db
 *
 * Estudiante : Gabriel Chiu  |  Carnet: 2026118
 * Correo     : gchiu-2026118@kinal.edu.gt
 */
public class VentanaPrincipal extends JFrame {

    // ── colores corporativos ──────────────────────────────
    private static final Color AZUL_OSCURO  = new Color(13, 71, 161);
    private static final Color AZUL_MEDIO   = new Color(25, 118, 210);
    private static final Color AZUL_CLARO   = new Color(187, 222, 251);
    private static final Color VERDE        = new Color(27, 94, 32);
    private static final Color ROJO         = new Color(183, 28, 28);
    private static final Color FONDO_FILA   = new Color(232, 245, 253);

    // ── componentes ───────────────────────────────────────
    private JTabbedPane         tabs;

    // tab Libros
    private JTable              tblLibros;
    private DefaultTableModel   mdlLibros;
    private JButton             btnCargarLibros;
    private JButton             btnLimpiarLibros;
    private JLabel              lblEstadoLibros;
    private JLabel              lblConteoLibros;

    // tab Clientes
    private JTable              tblClientes;
    private DefaultTableModel   mdlClientes;
    private JButton             btnCargarClientes;
    private JButton             btnLimpiarClientes;
    private JLabel              lblEstadoClientes;
    private JLabel              lblConteoClientes;

    // ─────────────────────────────────────────────────────
    public VentanaPrincipal() {
        construirUI();
        cargarLibros();
        cargarClientes();
    }

    // ── construcción de la interfaz ───────────────────────
    private void construirUI() {
        setTitle("EduTech – Sistema de Venta de Libros  |  edutech_db  |  Gabriel Chiu 2026118");
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setSize(1000, 620);
        setLocationRelativeTo(null);
        setResizable(true);

        // ── cabecera ──────────────────────────────────────
        JPanel pnlHeader = new JPanel(new BorderLayout());
        pnlHeader.setBackground(AZUL_OSCURO);
        pnlHeader.setBorder(BorderFactory.createEmptyBorder(14, 20, 14, 20));

        JLabel lblTitulo = new JLabel("📚  EduTech – Venta de Libros");
        lblTitulo.setFont(new Font("Segoe UI", Font.BOLD, 22));
        lblTitulo.setForeground(Color.WHITE);

        JLabel lblSub = new JLabel("Base de datos: edutech_db  •  Gabriel Chiu  •  Carnet: 2026118");
        lblSub.setFont(new Font("Segoe UI", Font.PLAIN, 12));
        lblSub.setForeground(AZUL_CLARO);

        pnlHeader.add(lblTitulo, BorderLayout.NORTH);
        pnlHeader.add(lblSub,   BorderLayout.SOUTH);

        // ── tabs ──────────────────────────────────────────
        tabs = new JTabbedPane();
        tabs.setFont(new Font("Segoe UI", Font.BOLD, 13));
        tabs.addTab("📖  Catálogo de Libros",  construirTabLibros());
        tabs.addTab("👥  Clientes",            construirTabClientes());

        // ── layout principal ──────────────────────────────
        setLayout(new BorderLayout());
        add(pnlHeader, BorderLayout.NORTH);
        add(tabs,      BorderLayout.CENTER);
    }

    // ── TAB LIBROS ────────────────────────────────────────
    private JPanel construirTabLibros() {
        JPanel panel = new JPanel(new BorderLayout());

        String[] cols = {"ID", "Título", "ISBN", "Categoría", "Editorial", "Precio (Q)", "Stock", "Año"};
        mdlLibros = new DefaultTableModel(cols, 0) {
            @Override public boolean isCellEditable(int r, int c) { return false; }
        };

        tblLibros = crearTabla(mdlLibros);
        tblLibros.getColumnModel().getColumn(0).setPreferredWidth(40);
        tblLibros.getColumnModel().getColumn(1).setPreferredWidth(250);
        tblLibros.getColumnModel().getColumn(2).setPreferredWidth(130);
        tblLibros.getColumnModel().getColumn(3).setPreferredWidth(120);
        tblLibros.getColumnModel().getColumn(4).setPreferredWidth(110);
        tblLibros.getColumnModel().getColumn(5).setPreferredWidth(90);
        tblLibros.getColumnModel().getColumn(6).setPreferredWidth(55);
        tblLibros.getColumnModel().getColumn(7).setPreferredWidth(50);

        JScrollPane scroll = new JScrollPane(tblLibros);
        scroll.setBorder(BorderFactory.createEmptyBorder(8, 12, 0, 12));

        btnCargarLibros  = crearBoton("↻  Recargar", VERDE);
        btnLimpiarLibros = crearBoton("✕  Limpiar",  ROJO);
        lblEstadoLibros  = crearLabelEstado("Listo.");
        lblConteoLibros  = crearLabelConteo("Registros: 0");

        btnCargarLibros.addActionListener(e -> cargarLibros());
        btnLimpiarLibros.addActionListener(e -> {
            mdlLibros.setRowCount(0);
            lblConteoLibros.setText("Registros: 0");
            lblEstadoLibros.setText("Tabla limpiada.");
        });

        panel.add(scroll,                           BorderLayout.CENTER);
        panel.add(construirBarraInferior(btnCargarLibros, btnLimpiarLibros,
                                         lblEstadoLibros, lblConteoLibros), BorderLayout.SOUTH);
        return panel;
    }

    // ── TAB CLIENTES ─────────────────────────────────────
    private JPanel construirTabClientes() {
        JPanel panel = new JPanel(new BorderLayout());

        String[] cols = {"ID", "Nombre", "Correo", "Teléfono", "Dirección"};
        mdlClientes = new DefaultTableModel(cols, 0) {
            @Override public boolean isCellEditable(int r, int c) { return false; }
        };

        tblClientes = crearTabla(mdlClientes);
        tblClientes.getColumnModel().getColumn(0).setPreferredWidth(40);
        tblClientes.getColumnModel().getColumn(1).setPreferredWidth(200);
        tblClientes.getColumnModel().getColumn(2).setPreferredWidth(200);
        tblClientes.getColumnModel().getColumn(3).setPreferredWidth(110);
        tblClientes.getColumnModel().getColumn(4).setPreferredWidth(220);

        JScrollPane scroll = new JScrollPane(tblClientes);
        scroll.setBorder(BorderFactory.createEmptyBorder(8, 12, 0, 12));

        btnCargarClientes  = crearBoton("↻  Recargar", VERDE);
        btnLimpiarClientes = crearBoton("✕  Limpiar",  ROJO);
        lblEstadoClientes  = crearLabelEstado("Listo.");
        lblConteoClientes  = crearLabelConteo("Registros: 0");

        btnCargarClientes.addActionListener(e -> cargarClientes());
        btnLimpiarClientes.addActionListener(e -> {
            mdlClientes.setRowCount(0);
            lblConteoClientes.setText("Registros: 0");
            lblEstadoClientes.setText("Tabla limpiada.");
        });

        panel.add(scroll,                               BorderLayout.CENTER);
        panel.add(construirBarraInferior(btnCargarClientes, btnLimpiarClientes,
                                         lblEstadoClientes, lblConteoClientes), BorderLayout.SOUTH);
        return panel;
    }

    // ── carga de datos ────────────────────────────────────
    private void cargarLibros() {
        mdlLibros.setRowCount(0);
        lblEstadoLibros.setText("Conectando a edutech_db…");

        LibroDAO dao  = new LibroDAO();
        List<Libro> lista = dao.listarTodos();
        if (lista.isEmpty()) lista = dao.listarTodosSQL();

        for (Libro l : lista) {
            mdlLibros.addRow(new Object[]{
                l.getIdLibro(), l.getTitulo(), l.getIsbn(),
                l.getCategoria(), l.getEditorial(),
                String.format("Q %.2f", l.getPrecio()),
                l.getStock(), l.getAnioPublicacion()
            });
        }

        int total = lista.size();
        lblConteoLibros.setText("Registros: " + total);
        lblEstadoLibros.setText(total > 0
            ? " " + total + " libros cargados correctamente."
            : "  Sin datos. Ejecuta primero los scripts SQL.");
    }

    private void cargarClientes() {
        mdlClientes.setRowCount(0);
        lblEstadoClientes.setText("Conectando a edutech_db…");

        ClienteDAO dao   = new ClienteDAO();
        List<Cliente> lista = dao.listarTodos();
        if (lista.isEmpty()) lista = dao.listarTodosSQL();

        for (Cliente c : lista) {
            mdlClientes.addRow(new Object[]{
                c.getIdCliente(), c.getNombre(), c.getCorreo(),
                c.getTelefono(),  c.getDireccion()
            });
        }

        int total = lista.size();
        lblConteoClientes.setText("Registros: " + total);
        lblEstadoClientes.setText(total > 0
            ? " " + total + " clientes cargados correctamente."
            : "  Sin datos. Ejecuta primero los scripts SQL.");
    }

    // ── utilidades de UI ──────────────────────────────────
    private JTable crearTabla(DefaultTableModel modelo) {
        JTable t = new JTable(modelo);
        t.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        t.setRowHeight(26);
        t.getTableHeader().setFont(new Font("Segoe UI", Font.BOLD, 13));
        t.getTableHeader().setBackground(AZUL_MEDIO);
        t.getTableHeader().setForeground(Color.WHITE);
        t.setSelectionBackground(AZUL_CLARO);
        t.setGridColor(new Color(220, 220, 220));
        t.setShowVerticalLines(true);
        t.setDefaultRenderer(Object.class, new DefaultTableCellRenderer() {
            @Override
            public Component getTableCellRendererComponent(
                    JTable tbl, Object val, boolean sel, boolean foc, int row, int col) {
                super.getTableCellRendererComponent(tbl, val, sel, foc, row, col);
                if (!sel) setBackground(row % 2 == 0 ? Color.WHITE : FONDO_FILA);
                setHorizontalAlignment(col == 0 ? CENTER : LEFT);
                return this;
            }
        });

        // centrar columna 0 en header también
        DefaultTableCellRenderer centrH = new DefaultTableCellRenderer();
        centrH.setHorizontalAlignment(CENTER);
        t.getColumnModel().getColumn(0).setHeaderRenderer(centrH);

        return t;
    }

    private JButton crearBoton(String texto, Color bg) {
        JButton btn = new JButton(texto);
        btn.setBackground(bg);
        btn.setForeground(Color.WHITE);
        btn.setFont(new Font("Segoe UI", Font.BOLD, 13));
        btn.setFocusPainted(false);
        btn.setBorderPainted(false);
        btn.setPreferredSize(new Dimension(140, 34));
        btn.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
        return btn;
    }

    private JLabel crearLabelEstado(String txt) {
        JLabel l = new JLabel(txt);
        l.setFont(new Font("Segoe UI", Font.PLAIN, 11));
        l.setForeground(new Color(80, 80, 80));
        return l;
    }

    private JLabel crearLabelConteo(String txt) {
        JLabel l = new JLabel(txt);
        l.setFont(new Font("Segoe UI", Font.BOLD, 11));
        l.setForeground(AZUL_OSCURO);
        return l;
    }

    private JPanel construirBarraInferior(JButton btnCargar, JButton btnLimpiar,
                                           JLabel lblEstado, JLabel lblConteo) {
        JPanel pnlBotones = new JPanel(new FlowLayout(FlowLayout.RIGHT, 10, 8));
        pnlBotones.setBorder(BorderFactory.createEmptyBorder(0, 12, 0, 12));
        pnlBotones.add(btnCargar);
        pnlBotones.add(btnLimpiar);

        JPanel pnlStatus = new JPanel(new BorderLayout());
        pnlStatus.setBorder(BorderFactory.createCompoundBorder(
            BorderFactory.createMatteBorder(1, 0, 0, 0, new Color(200, 200, 200)),
            BorderFactory.createEmptyBorder(4, 12, 4, 12)
        ));
        pnlStatus.setBackground(new Color(245, 245, 245));
        pnlStatus.add(lblEstado, BorderLayout.WEST);
        pnlStatus.add(lblConteo, BorderLayout.EAST);

        JPanel sur = new JPanel(new BorderLayout());
        sur.add(pnlBotones, BorderLayout.NORTH);
        sur.add(pnlStatus,  BorderLayout.SOUTH);
        return sur;
    }

    // ── entry point ───────────────────────────────────────
    public static void main(String[] args) {
        try {
            UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
        } catch (Exception ignored) {}

        SwingUtilities.invokeLater(() -> new VentanaPrincipal().setVisible(true));
    }
}
