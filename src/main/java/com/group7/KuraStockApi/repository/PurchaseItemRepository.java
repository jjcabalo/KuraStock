package com.group7.KuraStockApi.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.group7.KuraStockApi.model.PurchaseItem;

public interface PurchaseItemRepository extends JpaRepository<PurchaseItem, Long> {
}