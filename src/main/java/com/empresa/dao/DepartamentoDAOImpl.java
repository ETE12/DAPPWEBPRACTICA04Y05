package com.empresa.dao;

import com.empresa.model.Departamento;
import com.empresa.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class DepartamentoDAOImpl implements DepartamentoDAO {
    @Override
    public void guardar(Departamento departamento) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(departamento);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    @Override
    public Departamento buscar(int clave) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Departamento.class, clave);
        }
    }

    @Override
    public List<Departamento> buscarTodos() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from Departamento", Departamento.class).list();
        }
    }
}