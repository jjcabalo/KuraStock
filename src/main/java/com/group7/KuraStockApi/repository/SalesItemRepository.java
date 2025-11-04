package com.group7.KuraStockApi.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.group7.KuraStockApi.model.SalesItem;

@Repository
public interface SalesItemRepository extends JpaRepository<SalesItem, Long> {
}