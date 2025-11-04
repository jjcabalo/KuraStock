package com.group7.KuraStockApi.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.group7.KuraStockApi.model.Category;
import com.group7.KuraStockApi.repository.CategoryRepository;

@Service
public class CategoryService {

    @Autowired
    private CategoryRepository categoryRepository;

    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    public Category addCategory(String name) {
        if (categoryRepository.existsByCategoryName(name)) return null;
        Category category = new Category(name);
        return categoryRepository.save(category);
    }

    public Category updateCategory(Long id, String newName) {
        Optional<Category> category = categoryRepository.findById(id);
        if (category.isPresent()) {
            Category c = category.get();
            c.setCategoryName(newName);
            return categoryRepository.save(c);
        }
        return null;
    }

    public boolean deleteCategory(Long id) {
        if (!categoryRepository.existsById(id)) return false;
        categoryRepository.deleteById(id);
        return true;
    }
}