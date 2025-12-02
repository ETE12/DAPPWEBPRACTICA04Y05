package com.empresa.dao;
import com.empresa.model.Empleado;
import java.util.List;

public interface EmpleadoDAO {
    void guardar(Empleado empleado);
    void actualizar(Empleado empleado);
    void eliminar(int clave);
    Empleado buscar(int clave);
    List<Empleado> buscarTodos();
}