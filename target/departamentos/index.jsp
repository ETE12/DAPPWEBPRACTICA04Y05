<%@ page import="com.empresa.model.Empleado" %>
<%@ page import="com.empresa.model.Departamento" %>
<%@ page import="com.empresa.dao.EmpleadoDAO" %>
<%@ page import="com.empresa.dao.EmpleadoDAOImpl" %>
<%@ page import="com.empresa.dao.DepartamentoDAO" %>
<%@ page import="com.empresa.dao.DepartamentoDAOImpl" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    EmpleadoDAO empleadoDAO = new EmpleadoDAOImpl();
    DepartamentoDAO deptoDAO = new DepartamentoDAOImpl();
    String accion = request.getParameter("accion");

    if (deptoDAO.buscarTodos().isEmpty()) {
        deptoDAO.guardar(new Departamento("Recursos Humanos"));
        deptoDAO.guardar(new Departamento("Tecnología"));
    }

    if (accion != null) {
        switch (accion) {
            case "guardar": {
                Empleado empleado = new Empleado();
                empleado.setNombre(request.getParameter("nombre"));
                empleado.setDireccion(request.getParameter("direccion"));
                empleado.setTelefono(request.getParameter("telefono"));
                int deptoId = Integer.parseInt(request.getParameter("departamentoId"));
                empleado.setDepartamento(deptoDAO.buscar(deptoId));
                empleadoDAO.guardar(empleado);
                break;
            }
            case "actualizar": {
                Empleado empleado = new Empleado();
                empleado.setClave(Integer.parseInt(request.getParameter("clave")));
                empleado.setNombre(request.getParameter("nombre"));
                empleado.setDireccion(request.getParameter("direccion"));
                empleado.setTelefono(request.getParameter("telefono"));
                int deptoId = Integer.parseInt(request.getParameter("departamentoId"));
                empleado.setDepartamento(deptoDAO.buscar(deptoId));
                empleadoDAO.actualizar(empleado);
                break;
            }
            case "eliminar": {
                int clave = Integer.parseInt(request.getParameter("clave"));
                empleadoDAO.eliminar(clave);
                break;
            }
        }
        response.sendRedirect("index.jsp");
        return;
    }

    List<Empleado> listaEmpleados = empleadoDAO.buscarTodos();
    List<Departamento> listaDepartamentos = deptoDAO.buscarTodos();
    Empleado empleadoEditar = null;
    String accionEditar = request.getParameter("accionEditar");
    if ("editar".equals(accionEditar)) {
        int clave = Integer.parseInt(request.getParameter("clave"));
        empleadoEditar = empleadoDAO.buscar(clave);
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>CRUD con Hibernate 5</title>
    <style>
        body { font-family: sans-serif; background: #f4f4f4; margin: 20px; }
        .container { max-width: 900px; margin: auto; background: #fff; padding: 20px; box-shadow: 0 0 10px #ccc; }
        h1, h2 { color: #333; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #f2f2f2; }
        .form-group { margin-bottom: 10px; }
        .form-group label { display: block; margin-bottom: 5px; }
        .form-control { width: 98%; padding: 8px; border: 1px solid #ccc; }
        .btn { padding: 10px 15px; border: none; cursor: pointer; color: white; }
        .btn-primary { background: #007bff; }
        .btn-link { background: none; color: #007bff; padding: 0; text-decoration: underline; }
    </style>
</head>
<body>
<div class="container">
    <h1>Gestión de Empleados</h1>
    
    <h2><%= empleadoEditar != null ? "Editar Empleado" : "Agregar Nuevo Empleado" %></h2>
    <form method="POST" action="index.jsp">
        <input type="hidden" name="accion" value="<%= empleadoEditar != null ? "actualizar" : "guardar" %>">
        <% if (empleadoEditar != null) { %>
            <input type="hidden" name="clave" value="<%= empleadoEditar.getClave() %>">
        <% } %>
        
        <div class="form-group">
            <label>Nombre:</label>
            <input type="text" name="nombre" class="form-control" value="<%= empleadoEditar != null ? empleadoEditar.getNombre() : "" %>" required>
        </div>
        <div class="form-group">
            <label>Dirección:</label>
            <input type="text" name="direccion" class="form-control" value="<%= empleadoEditar != null ? empleadoEditar.getDireccion() : "" %>">
        </div>
        <div class="form-group">
            <label>Teléfono:</label>
            <input type="text" name="telefono" class="form-control" value="<%= empleadoEditar != null ? empleadoEditar.getTelefono() : "" %>">
        </div>
        <div class="form-group">
            <label>Departamento:</label>
            <select name="departamentoId" class="form-control">
                <% for (Departamento depto : listaDepartamentos) { 
                    boolean seleccionado = empleadoEditar != null && empleadoEditar.getDepartamento() != null && empleadoEditar.getDepartamento().getClave() == depto.getClave();
                %>
                    <option value="<%= depto.getClave() %>" <%= seleccionado ? "selected" : "" %>>
                        <%= depto.getNombre() %>
                    </option>
                <% } %>
            </select>
        </div>
        <button type="submit" class="btn btn-primary"><%= empleadoEditar != null ? "Actualizar" : "Guardar" %></button>
        <% if (empleadoEditar != null) { %>
            <a href="index.jsp">Cancelar Edición</a>
        <% } %>
    </form>

    <hr>

    <h2>Lista de Empleados</h2>
    <table>
        <tr>
            <th>Clave</th>
            <th>Nombre</th>
            <th>Departamento</th>
            <th>Acciones</th>
        </tr>
        <% for (Empleado emp : listaEmpleados) { %>
        <tr>
            <td><%= emp.getClave() %></td>
            <td><%= emp.getNombre() %></td>
            <td><%= emp.getDepartamento() != null ? emp.getDepartamento().getNombre() : "N/A" %></td>
            <td>
                <a href="index.jsp?accionEditar=editar&clave=<%= emp.getClave() %>">Editar</a> |
                <a href="index.jsp?accion=eliminar&clave=<%= emp.getClave() %>" onclick="return confirm('¿Confirmas la eliminación?')">Eliminar</a>
            </td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>