package com.group7.KuraStockApi.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.group7.KuraStockApi.dto.StockOutRequest;
import com.group7.KuraStockApi.model.Product;
import com.group7.KuraStockApi.model.SalesItem;
import com.group7.KuraStockApi.model.SalesOrder;
import com.group7.KuraStockApi.model.StockOut;
import com.group7.KuraStockApi.repository.ProductRepository;
import com.group7.KuraStockApi.repository.SalesOrderRepository;
import com.group7.KuraStockApi.repository.StockOutRepository;

@RestController
@RequestMapping("/api/stockout")
@CrossOrigin(origins = "*")
public class StockOutController {

    @Autowired
    private StockOutRepository stockOutRepository;

    @Autowired
    private SalesOrderRepository salesOrderRepository;

    @Autowired
    private ProductRepository productRepository;

    // 🟢 Create new stock-out record
    @PostMapping("/create")
    public StockOut createStockOut(@RequestBody StockOut stockOut) {
        // ✅ Get the related sales order
        SalesOrder order = salesOrderRepository.findById(stockOut.getSalesOrder().getId())
                .orElseThrow(() -> new RuntimeException("Sales Order not found"));

        // ✅ Deduct stock for each item in the order
        for (SalesItem item : order.getItems()) {
            Product product = productRepository.findById(item.getProduct().getId())
                    .orElseThrow(() -> new RuntimeException("Product not found"));

            int currentStock = product.getInStock(); // or getStock(), depends on your field
            int quantity = item.getQuantity();

            if (currentStock < quantity) {
                throw new RuntimeException("Insufficient stock for product: " + product.getProductName());
            }

            product.setInStock(currentStock - quantity);
            productRepository.save(product);
        }

        // ✅ Save the stock-out record
        stockOut.setSalesOrder(order);
        stockOut.setTransactionDate(LocalDate.now());
        return stockOutRepository.save(stockOut);
    }

    // 🟢 Get all stock-out records
    @GetMapping("/all")
    public List<StockOut> getAllStockOuts() {
        return stockOutRepository.findAll();
    }

    @DeleteMapping("/{salesOrderId}")
    public ResponseEntity<?> stockOut(@PathVariable Long salesOrderId) {
        SalesOrder order = salesOrderRepository.findById(salesOrderId).orElse(null);
        if (order == null) {
            return ResponseEntity.badRequest().body("Sales order not found.");
        }

        // Deduct each product’s stock based on items
        for (SalesItem item : order.getItems()) {
            Product product = item.getProduct();
            if (product != null) {
                int newStock = product.getInStock() - item.getQuantity();
                product.setInStock(Math.max(newStock, 0));
                productRepository.save(product);
            }
        }

        // Delete the sales order and its items
        salesOrderRepository.delete(order);

        return ResponseEntity.ok("Sales order successfully stocked out and deleted.");
    }

    @GetMapping
    public String viewStocksPage(Model model) {
        model.addAttribute("stockOutList", stockOutRepository.findAll());
        return "stocks";
    }

    @PostMapping("/{orderId}")
    public ResponseEntity<?> stockOut(@PathVariable Long orderId, @RequestBody StockOutRequest request) {
        try {
            SalesOrder order = salesOrderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Sales order not found."));

            // ✅ Prevent duplicate stock-outs
            if (order.isSold()) {
                return ResponseEntity.badRequest().body("This sales order has already been stocked out.");
            }

            // ✅ Validate stock first
            for (SalesItem item : order.getItems()) {
                Product product = item.getProduct();
                if (product == null) {
                    return ResponseEntity.badRequest().body("Invalid sales item: missing product reference.");
                }
                if (product.getInStock() < item.getQuantity()) {
                    return ResponseEntity.badRequest()
                            .body("Insufficient stock for product: " + product.getProductName());
                }
            }

            // ✅ Deduct stock
            for (SalesItem item : order.getItems()) {
                Product product = item.getProduct();
                product.setInStock(product.getInStock() - item.getQuantity());
                productRepository.save(product);
            }

            // ✅ Save StockOut record
            StockOut stockOut = new StockOut();
            stockOut.setSalesOrder(order);
            stockOut.setTransactionDate(request.getTransactionDate());
            stockOut.setAdditionalNotes(request.getNotes());
            stockOutRepository.save(stockOut);

            // ✅ Mark SalesOrder as sold instead of deleting
            order.setSold(true);
            salesOrderRepository.save(order);

            return ResponseEntity.ok("✅ Stock out recorded successfully!");
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().body("❌ " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.internalServerError().body("❌ Server error: " + e.getMessage());
        }
    }
}
