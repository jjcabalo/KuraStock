package com.group7.KuraStockApi.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.group7.KuraStockApi.model.SalesOrder;

@Repository
public interface SalesOrderRepository extends JpaRepository<SalesOrder, Long> {
    SalesOrder findTopByOrderByIdDesc(); // For generating next SO number
}