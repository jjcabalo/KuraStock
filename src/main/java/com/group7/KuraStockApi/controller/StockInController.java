package com.group7.KuraStockApi.controller;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.group7.KuraStockApi.model.PurchaseOrder;
import com.group7.KuraStockApi.model.StockIn;
import com.group7.KuraStockApi.repository.PurchaseOrderRepository;
import com.group7.KuraStockApi.repository.StockInRepository;

@RestController
@RequestMapping("/api/stockin")
public class StockInController {

    @Autowired
    private StockInRepository stockInRepo;

    @Autowired
    private PurchaseOrderRepository purchaseOrderRepo;

    // ✅ API: Get all stock-ins (for displaying in stocks.ftl)
    @GetMapping
    public List<StockIn> getAllStockIns() {
        return stockInRepo.findAll();
    }

    
    // ✅ API: Record a new stock-in
    @PostMapping
    public ResponseEntity<?> recordStockIn(
            @RequestParam Long purchaseOrderId,
            @RequestParam String transactionDate,
            @RequestParam(required = false) String additionalNotes) {

        try {
            PurchaseOrder po = purchaseOrderRepo.findById(purchaseOrderId)
                    .orElseThrow(() -> new RuntimeException("Purchase order not found"));

            if (po.isStocked()) {
                return ResponseEntity.badRequest().body(Map.of("error", "This purchase order is already stocked in."));
            }

            // ✅ Create StockIn record
            StockIn stockIn = new StockIn();
            stockIn.setPurchaseOrder(po);
            stockIn.setTransactionDate(LocalDate.parse(transactionDate));
            stockIn.setAdditionalNotes(additionalNotes);
            stockInRepo.save(stockIn);

            // ✅ Increase product quantities
            for (var item : po.getItems()) {
                var product = item.getProduct();
                product.setInStock(product.getInStock() + item.getQuantity());
            }

            // ✅ Mark PO as stocked and save
            po.setStocked(true);
            purchaseOrderRepo.save(po);

            return ResponseEntity.ok(Map.of("message", "Stock-in recorded successfully and inventory updated!"));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }
}
