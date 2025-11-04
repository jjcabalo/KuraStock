package com.group7.KuraStockApi.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.group7.KuraStockApi.model.Product;
import com.group7.KuraStockApi.model.SalesItem;
import com.group7.KuraStockApi.model.SalesOrder;
import com.group7.KuraStockApi.repository.ProductRepository;
import com.group7.KuraStockApi.repository.SalesItemRepository;
import com.group7.KuraStockApi.repository.SalesOrderRepository;

@RestController
@RequestMapping("/api/sales")
@CrossOrigin(origins = "*")
public class SalesOrderController {

    @Autowired
    private SalesOrderRepository salesOrderRepository;

    @Autowired
    private SalesItemRepository salesItemRepository;

    @Autowired
    private ProductRepository productRepository;

    // 🟢 Create new sales order
    @PostMapping("/create")
    public SalesOrder createSalesOrder(@RequestBody SalesOrder salesOrder) {
        // Generate SO Number
        SalesOrder lastOrder = salesOrderRepository.findTopByOrderByIdDesc();
        int nextNumber = (lastOrder == null) ? 1 : lastOrder.getId().intValue() + 1;
        salesOrder.setSoNumber("SO-" + String.format("%04d", nextNumber));

        // Compute total price
        double total = 0;
        for (SalesItem item : salesOrder.getItems()) {
            Product product = productRepository.findById(item.getProduct().getId())
                    .orElseThrow(() -> new RuntimeException("Product not found"));
            item.setSalesOrder(salesOrder);
            item.setPrice(product.getUnitPrice() * item.getQuantity());
            total += item.getPrice();
        }
        salesOrder.setTotalPrice(total);

        SalesOrder savedOrder = salesOrderRepository.save(salesOrder);
        salesItemRepository.saveAll(salesOrder.getItems());
        return savedOrder;
    }

    // 🟢 Get all sales orders
    @GetMapping("/all")
    public List<SalesOrder> getAllSalesOrders() {
        return salesOrderRepository.findAll();
    }

    @GetMapping("/{id}")
    public SalesOrder getSalesOrderById(@PathVariable Long id) {
        return salesOrderRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Sales order not found"));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteSalesOrder(@PathVariable Long id) {
        SalesOrder order = salesOrderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Sales order not found"));

        salesOrderRepository.delete(order);
        return ResponseEntity.ok("Sales order deleted successfully");
    }
}