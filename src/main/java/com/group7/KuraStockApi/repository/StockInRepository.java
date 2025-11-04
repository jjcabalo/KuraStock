package com.group7.KuraStockApi.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.group7.KuraStockApi.model.StockIn;

public interface StockInRepository extends JpaRepository<StockIn, Long> {
}