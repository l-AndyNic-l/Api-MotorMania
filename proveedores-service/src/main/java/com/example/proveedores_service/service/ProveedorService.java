package com.example.proveedores_service.service;

import com.example.proveedores_service.model.Proveedor;
import com.example.proveedores_service.repository.ProveedorRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ProveedorService {

    @Autowired
    private ProveedorRepository proveedorRepository;

    public List<Proveedor> getAll() {
        return proveedorRepository.findAll();
    }

    public Proveedor getOne(Long id) {
        return proveedorRepository.findById(id).orElse(null);
    }

    public Proveedor save(Proveedor proveedor) {
        return proveedorRepository.save(proveedor);
    }

    public void delete(Long id) {
        proveedorRepository.deleteById(id);
    }

    public Proveedor update(Long id, Proveedor proveedor) {
        Proveedor proveedorActualizado = proveedorRepository.findById(id).orElse(null);

        if (proveedorActualizado == null) {
            return null;
        }

        proveedor.setId(proveedorActualizado.getId());
        return proveedorRepository.save(proveedor);
    }
}
