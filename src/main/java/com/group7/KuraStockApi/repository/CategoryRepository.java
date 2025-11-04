package com.group7.KuraStockApi.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.group7.KuraStockApi.model.Category;

public interface CategoryRepository extends JpaRepository<Category, Long> {
    boolean existsByCategoryName(String categoryName);
}
