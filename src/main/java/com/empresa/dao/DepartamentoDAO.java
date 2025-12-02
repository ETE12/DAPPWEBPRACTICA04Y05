package com.empresa.dao;
import com.empresa.model.Departamento;
import java.util.List;

public interface DepartamentoDAO {
    void guardar(Departamento departamento);
    Departamento buscar(int clave);
    List<Departamento> buscarTodos();
}