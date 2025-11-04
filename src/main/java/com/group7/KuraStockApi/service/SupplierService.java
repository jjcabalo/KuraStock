package com.group7.KuraStockApi.service;

import com.group7.KuraStockApi.model.Supplier;
import com.group7.KuraStockApi.repository.SupplierRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SupplierService {

    @Autowired
    private SupplierRepository supplierRepository;

    public List<Supplier> getAllSuppliers() {
        return supplierRepository.findAll();
    }

    public Supplier addSupplier(Supplier supplier) {
        return supplierRepository.save(supplier);
    }

    public Supplier updateSupplier(Long id, Supplier updatedSupplier) {
        return supplierRepository.findById(id).map(supplier -> {
            supplier.setCompanyName(updatedSupplier.getCompanyName());
            supplier.setContactNumber(updatedSupplier.getContactNumber());
            supplier.setEmail(updatedSupplier.getEmail());
            supplier.setStatus(updatedSupplier.getStatus());
            supplier.setAddress(updatedSupplier.getAddress());
            supplier.setPaymentOption(updatedSupplier.getPaymentOption());
            return supplierRepository.save(supplier);
        }).orElse(null);
    }

    public boolean deleteSupplier(Long id) {
        if (supplierRepository.existsById(id)) {
            supplierRepository.deleteById(id);
            return true;
        }
        return false;
    }
}
