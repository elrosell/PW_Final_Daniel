<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Eliminar producto</title>

    <!-- Igual que los demás: usa style.css -->
    <link rel="stylesheet" href="style.css">
    <script src="ui.js" defer></script>
</head>
<body>
<div class="app-shell">
    <!-- HEADER -->
    <header class="app-header fade-in-up">
        <div class="logo-badge">CRUD</div>

        <nav class="top-nav">
            <a href="index.html">Inicio</a>
            <a href="registroProducto.html">Registro de producto</a>
            <a href="listaProducto.jsp">Lista de productos</a>
            <a href="eliminarProducto.jsp" class="active">Eliminar productos</a>
            <a href="modificarProducto.html">Modificar productos</a>
        </nav>
    </header>

    <!-- CONTENIDO -->
    <main class="fade-in-up">
        <section class="card">
            <div class="card-header">
                <h1 class="card-title">Eliminar producto</h1>
                <span class="card-badge">Administración</span>
            </div>

            <p class="hero-text">
                Selecciona el producto que deseas eliminar.  
                Esta acción <strong>no se puede deshacer</strong>.
            </p>

            <div class="table-wrapper">
                <table class="tabla-bonita">
                    <thead>
                    <tr>
                        <th>Código</th>
                        <th>Nombre</th>
                        <th>Marca</th>
                        <th>Precio</th>
                        <th>Acción</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection conecta = null;
                        PreparedStatement st = null;
                        ResultSet rs = null;

                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conecta = DriverManager.getConnection(
                                    "jdbc:mysql://localhost:3306/prueba",
                                    "root",
                                    "n0m310"
                            );

                            st = conecta.prepareStatement("SELECT * FROM productos");
                            rs = st.executeQuery();

                            while (rs.next()) {
                    %>
                    <tr>
                        <td class="chip bad"><%= rs.getInt("codigo") %></td>
                        <td><%= rs.getString("nombre") %></td>
                        <td><%= rs.getString("marca") %></td>
                        <td>$ <%= rs.getDouble("precio") %></td>
                        <td>
                            <a class="btn btn-danger"
                               href="eliminaProducto.jsp?codigo=<%= rs.getInt("codigo") %>"
                               onclick="return confirm('¿Estás seguro de que deseas eliminar este producto?');">
                                Eliminar
                            </a>
                        </td>
                    </tr>
                    <%
                            }
                        } catch (Exception e) {
                    %>
                    <tr>
                        <td colspan="5">
                            Ocurrió un error al cargar los productos:
                            <%= e.getMessage() %>
                        </td>
                    </tr>
                    <%
                        } finally {
                            if (rs != null) try { rs.close(); } catch (Exception ex) {}
                            if (st != null) try { st.close(); } catch (Exception ex) {}
                            if (conecta != null) try { conecta.close(); } catch (Exception ex) {}
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

    <footer class="app-footer fade-in-up">
        <p>© Desarrollado por <span class="highlight">Flores Mateo Emilio Antonio</span>.</p>
    </footer>
</div>
</body>
</html>
