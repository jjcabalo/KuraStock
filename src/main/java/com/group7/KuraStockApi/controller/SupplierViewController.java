package com.group7.KuraStockApi.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.group7.KuraStockApi.model.Supplier;
import com.group7.KuraStockApi.service.SupplierService;

@Controller
public class SupplierViewController {

    @Autowired
    private SupplierService supplierService;

    @GetMapping("/suppliers")
    public String showSuppliersPage(Model model) {
        List<Supplier> suppliers = supplierService.getAllSuppliers();
        model.addAttribute("suppliers", suppliers); // ✅ send to FTL
        return "suppliers"; // ✅ renders suppliers.ftl
    }
}
