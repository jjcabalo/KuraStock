package com.group7.KuraStockApi.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.group7.KuraStockApi.model.Product;
import com.group7.KuraStockApi.model.PurchaseItem;
import com.group7.KuraStockApi.model.PurchaseOrder;
import com.group7.KuraStockApi.model.Supplier;
import com.group7.KuraStockApi.repository.ProductRepository;
import com.group7.KuraStockApi.repository.PurchaseItemRepository;
import com.group7.KuraStockApi.repository.PurchaseOrderRepository;
import com.group7.KuraStockApi.repository.SupplierRepository;

@Controller
public class PurchaseOrderController {

    @Autowired
    private PurchaseOrderRepository purchaseOrderRepo;

    @Autowired
    private SupplierRepository supplierRepo;

    @Autowired
    private ProductRepository productRepo;

    @Autowired
    private PurchaseItemRepository purchaseItemRepo;

    // ========== PAGE ==========
    @GetMapping("/purchase")
    public String purchaseOrdersPage(Model model, HttpServletResponse response) {
        response.setHeader("Cache-Control", "no-store");
        model.addAttribute("purchaseOrderList", purchaseOrderRepo.findAll());
        model.addAttribute("suppliers", supplierRepo.findAll());
        model.addAttribute("products", productRepo.findAll());
        return "purchase"; // purchase.ftl
    }

    @PostMapping("/api/purchase")
    @ResponseBody
    public ResponseEntity<?> createPurchaseOrder(@RequestBody Map<String, Object> payload) {
        try {
            Long supplierId = Long.valueOf(payload.get("supplierId").toString());
            Supplier supplier = supplierRepo.findById(supplierId)
                    .orElseThrow(() -> new RuntimeException("Supplier not found"));

            List<Map<String, Object>> itemsList = (List<Map<String, Object>>) payload.get("items");
            double totalAmount = 0.0;

            // 🔹 Get the last purchase order to determine the next PO number
            PurchaseOrder lastPo = purchaseOrderRepo.findTopByOrderByIdDesc();
            String newPoNumber = generateNextPoNumber(lastPo != null ? lastPo.getPoNumber() : null);

            PurchaseOrder po = new PurchaseOrder();
            po.setPoNumber(newPoNumber);
            po.setSupplier(supplier);
            po.setOrderDate(LocalDate.now());

            List<PurchaseItem> purchaseItems = new ArrayList<>();

            for (Map<String, Object> i : itemsList) {
                Long productId = Long.valueOf(i.get("productId").toString());
                int quantity = Integer.parseInt(i.get("quantity").toString());
                double unitPrice = Double.parseDouble(i.get("unitPrice").toString());
                Product product = productRepo.findById(productId)
                        .orElseThrow(() -> new RuntimeException("Product not found"));

                PurchaseItem item = new PurchaseItem();
                item.setPurchaseOrder(po);
                item.setProduct(product);
                item.setQuantity(quantity);
                item.setUnitPrice(unitPrice);
                item.setTotalPrice(quantity * unitPrice);

                totalAmount += item.getTotalPrice();
                purchaseItems.add(item);
            }

            po.setItems(purchaseItems);
            po.setTotalAmount(totalAmount);
            purchaseOrderRepo.save(po);

            return ResponseEntity.ok(Map.of("message", "Purchase order created successfully"));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

// 🔹 Helper method for generating next PO number
    private String generateNextPoNumber(String lastNumber) {
        if (lastNumber == null) return "PO-0001";

        try {
            int num = Integer.parseInt(lastNumber.substring(3)) + 1;
            return String.format("PO-%04d", num);
        } catch (Exception e) {
            return "PO-0001";
        }
    }

    @PostMapping("/api/purchase/delete")
    @ResponseBody
    public ResponseEntity<?> deletePurchaseOrder(@RequestParam Long id) {
        try {
            PurchaseOrder po = purchaseOrderRepo.findById(id)
                    .orElseThrow(() -> new RuntimeException("Purchase order not found"));

            if (po.isStocked()) {
                return ResponseEntity.badRequest().body(Map.of("error", "Cannot delete a stocked purchase order."));
            }

            purchaseOrderRepo.delete(po);
            return ResponseEntity.ok(Map.of("message", "Purchase order deleted successfully."));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

        // ========== READ ONE (for View Modal) ==========
    @GetMapping("/api/purchase/{id}")
    @ResponseBody
    public ResponseEntity<?> getPurchaseOrderById(@PathVariable Long id) {
        try {
            PurchaseOrder po = purchaseOrderRepo.findById(id)
                .orElseThrow(() -> new RuntimeException("Purchase order not found"));

            // force load items + supplier to avoid LazyInitializationException
            po.getSupplier().getCompanyName();
            po.getItems().forEach(item -> {
                item.getProduct().getProductName();
            });

            return ResponseEntity.ok(po);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

}
