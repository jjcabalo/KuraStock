package com.group7.KuraStockApi.controller;

import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.group7.KuraStockApi.model.Product;
import com.group7.KuraStockApi.repository.ProductRepository;
import com.group7.KuraStockApi.repository.PurchaseOrderRepository;
import com.group7.KuraStockApi.repository.SalesOrderRepository;
import com.group7.KuraStockApi.repository.StockInRepository;
import com.group7.KuraStockApi.repository.StockOutRepository;

@Controller
public class PageController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private SalesOrderRepository salesOrderRepository;

    @Autowired
    private StockOutRepository stockOutRepository;

    @Autowired
    private StockInRepository stockInRepository;

    @Autowired
    private PurchaseOrderRepository purchaseOrderRepository;

    @Autowired
    private com.group7.KuraStockApi.repository.SupplierRepository supplierRepository;

    @GetMapping("/")
    public String home() {
        return "signin";
    }

    @GetMapping("/signin")
    public String signin() {
        return "signin";
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpServletResponse response, Model model) {
        setNoCacheHeaders(response);

        long totalProducts = productRepository.count();
        long totalInStockItems = productRepository.findAll()
                .stream()
                .mapToLong(Product::getInStock)
                .sum();

        double totalInventoryValue = productRepository.findAll()
                .stream()
                .mapToDouble(p -> p.getInStock() * p.getUnitPrice())
                .sum();

        long totalOrders = salesOrderRepository.count();

        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("totalInStockItems", totalInStockItems);
        model.addAttribute("totalInventoryValue", totalInventoryValue);
        model.addAttribute("totalOrders", totalOrders);

        // ----- TOP PRODUCTS BY CATEGORY -----
        List<Object[]> topProducts = productRepository.findTopProductsByCategory();
        List<String> categories = new ArrayList<>();
        List<Long> productCounts = new ArrayList<>();
        for (Object[] row : topProducts) {
            categories.add((String) row[0]);       // category name
            productCounts.add((Long) row[1]);      // total count
        }
        model.addAttribute("categories", categories);
        model.addAttribute("productCounts", productCounts);

        // ----- TOP SUPPLIERS -----
        List<Object[]> topSuppliers = supplierRepository.findTopSuppliers();
        List<String> supplierNames = new ArrayList<>();
        List<Long> supplierTotals = new ArrayList<>();
        for (Object[] row : topSuppliers) {
            supplierNames.add((String) row[0]);
            supplierTotals.add((Long) row[1]);
        }
        model.addAttribute("supplierNames", supplierNames);
        model.addAttribute("supplierTotals", supplierTotals);
        return "dashboard";
    }

    @GetMapping("/products")
    public String products(HttpServletResponse response) {
        setNoCacheHeaders(response);
        return "products";
    }

    // ✅ Updated /sales route
    @GetMapping("/sales")
    public String sales(HttpServletResponse response, Model model) {
        model.addAttribute("productList", productRepository.findAll());
        model.addAttribute("salesList", salesOrderRepository.findAll());
        return "sales";
    }

    @GetMapping("/stocks")
    public String stocks(Model model, HttpServletResponse response) {
        setNoCacheHeaders(response);
        model.addAttribute("stockOutList", stockOutRepository.findAll());
        model.addAttribute("stockInList", stockInRepository.findAll());
        model.addAttribute("purchaseOrders", purchaseOrderRepository.findAll());
        return "stocks";
    }

    @GetMapping("/reports")
    public String reports(HttpServletResponse response) {
        setNoCacheHeaders(response);
        return "reports";
    }

    @GetMapping("/settings")
    public String settings(HttpServletResponse response) {
        setNoCacheHeaders(response);
        return "settings";
    }

    private void setNoCacheHeaders(HttpServletResponse response) {
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
    }
}