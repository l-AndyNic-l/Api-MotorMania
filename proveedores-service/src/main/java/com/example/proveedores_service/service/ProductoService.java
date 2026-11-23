package com.example.proveedores_service.service;

import com.example.proveedores_service.model.Producto;
import com.example.proveedores_service.repository.ProductosRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductoService {

    @Autowired
    private ProductosRepository productosRepository;

    public List<Producto> getAll() {
        return productosRepository.findAll();
    }

    public List<Producto> getAllProveedor(Long proveedor) {
        return productosRepository.findAllByIdProveedor(proveedor);
    }

    public Producto getOne(Long id) {
        return productosRepository.findById(id).orElse(null);
    }

    public Producto save(Producto producto) {
        return productosRepository.save(producto);
    }

    public void delete(Long id) {
        productosRepository.deleteById(id);
    }

    public Producto update(Long id, Producto producto) {
        Producto productoActualizado = productosRepository.findById(id).orElse(null);

        if (productoActualizado == null) {
            return null;
        }

        producto.setId(productoActualizado.getId());
        return productosRepository.save(producto);
    }
}
