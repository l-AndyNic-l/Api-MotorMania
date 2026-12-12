package com.example.proveedores_service.repository;

import com.example.proveedores_service.model.Producto;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductosRepository extends JpaRepository<Producto, Long> {

    List<Producto> findAllByIdProveedor(Long idProveedor);
}
