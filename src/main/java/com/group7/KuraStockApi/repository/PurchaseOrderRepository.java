package com.group7.KuraStockApi.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.group7.KuraStockApi.model.PurchaseOrder;

@Repository
public interface PurchaseOrderRepository extends JpaRepository<PurchaseOrder, Long> {

    // Optional: You can keep this if you still use countAllOrders() anywhere else
    // long countAllOrders();

    // ✅ This gets the last created purchase order (highest ID)
    PurchaseOrder findTopByOrderByIdDesc();
}