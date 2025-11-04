package com.group7.KuraStockApi.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.group7.KuraStockApi.model.Supplier;

@Repository
public interface SupplierRepository extends JpaRepository<Supplier, Long> {
    @Query("SELECT s.companyName, COUNT(po) FROM PurchaseOrder po JOIN po.supplier s GROUP BY s.companyName ORDER BY COUNT(po) DESC")
    List<Object[]> findTopSuppliers();
}
