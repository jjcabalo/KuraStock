package com.group7.KuraStockApi.controller;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType; // ✅ explicitly import util classes
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.group7.KuraStockApi.model.Category;
import com.group7.KuraStockApi.model.Product;
import com.group7.KuraStockApi.model.PurchaseOrder;
import com.group7.KuraStockApi.model.Supplier;
import com.group7.KuraStockApi.repository.CategoryRepository;
import com.group7.KuraStockApi.repository.ProductRepository;
import com.group7.KuraStockApi.repository.PurchaseOrderRepository;
import com.group7.KuraStockApi.repository.StockInRepository;
import com.group7.KuraStockApi.repository.StockOutRepository;
import com.group7.KuraStockApi.repository.SupplierRepository;
import com.itextpdf.text.BaseColor;
import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.PageSize;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

@RestController
@RequestMapping("/api/reports")
public class ReportController {

    @Autowired
    private ProductRepository productRepo;
    @Autowired
    private SupplierRepository supplierRepo;
    @Autowired
    private CategoryRepository categoryRepo;
    @Autowired
    private PurchaseOrderRepository purchaseRepo;
    @Autowired
    private StockInRepository stockInRepo;
    @Autowired
    private StockOutRepository stockOutRepo;

    private ByteArrayInputStream generatePdf(String title, String[] headers, List<String[]> data) throws DocumentException {
        Document document = new Document(PageSize.A4);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        PdfWriter.getInstance(document, out);
        document.open();

        // Title
        Font titleFont = new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD);
        Paragraph titlePara = new Paragraph(title, titleFont);
        titlePara.setAlignment(Element.ALIGN_CENTER);
        titlePara.setSpacingAfter(20);
        document.add(titlePara);

        // Table
        PdfPTable table = new PdfPTable(headers.length);
        table.setWidthPercentage(100);

        Font headerFont = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD);
        for (String h : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(h, headerFont));
            cell.setBackgroundColor(BaseColor.LIGHT_GRAY);
            table.addCell(cell);
        }

        for (String[] row : data) {
            for (String col : row) {
                table.addCell(new Phrase(col));
            }
        }

        document.add(table);
        document.close();

        return new ByteArrayInputStream(out.toByteArray());
    }

    // === REPORT: Inventory Summary ===
    @GetMapping("/inventory-summary")
    public ResponseEntity<byte[]> getInventorySummary() throws Exception {
        List<Product> products = productRepo.findAll();
        List<String[]> rows = new ArrayList<>();
        for (Product p : products) {
            rows.add(new String[]{
                    p.getSkuNumber(),
                    p.getProductName(),
                    p.getCategory() != null ? p.getCategory().getCategoryName() : "-",
                    String.valueOf(p.getInStock()),
                    String.format("₱%.2f", p.getUnitPrice())
            });
        }

        ByteArrayInputStream pdf = generatePdf(
                "Inventory Summary",
                new String[]{"SKU", "Product Name", "Category", "In Stock", "Unit Price"},
                rows
        );

        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Disposition", "inline; filename=inventory-summary.pdf");
        return ResponseEntity.ok().headers(headers).contentType(MediaType.APPLICATION_PDF).body(pdf.readAllBytes());
    }

    // === REPORT: Suppliers ===
    @GetMapping("/suppliers")
    public ResponseEntity<byte[]> getSuppliersReport() throws Exception {
        List<Supplier> suppliers = supplierRepo.findAll();
        List<String[]> rows = new ArrayList<>();
        for (Supplier s : suppliers) {
            rows.add(new String[]{
                    s.getCompanyName(),
                    s.getContactNumber(),
                    s.getEmail(),
                    s.getAddress(),
                    s.getPaymentOption(),
                    s.getStatus()
            });
        }

        ByteArrayInputStream pdf = generatePdf(
                "List of Suppliers",
                new String[]{"Company", "Contact", "Email", "Address", "Payment", "Status"},
                rows
        );

        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Disposition", "inline; filename=suppliers.pdf");
        return ResponseEntity.ok().headers(headers).contentType(MediaType.APPLICATION_PDF).body(pdf.readAllBytes());
    }

    // === REPORT: Categories ===
    @GetMapping("/categories")
    public ResponseEntity<byte[]> getCategoriesReport() throws Exception {
        List<Category> categories = categoryRepo.findAll();
        List<String[]> rows = new ArrayList<>();
        for (Category c : categories) {
            rows.add(new String[]{String.valueOf(c.getId()), c.getCategoryName()});
        }

        ByteArrayInputStream pdf = generatePdf(
                "List of Categories",
                new String[]{"ID", "Category Name"},
                rows
        );

        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Disposition", "inline; filename=categories.pdf");
        return ResponseEntity.ok().headers(headers).contentType(MediaType.APPLICATION_PDF).body(pdf.readAllBytes());
    }

    // === REPORT: Purchase Orders ===
    @GetMapping("/purchases")
    public ResponseEntity<byte[]> getPurchasesReport() throws Exception {
        List<PurchaseOrder> purchases = purchaseRepo.findAll();
        List<String[]> rows = new ArrayList<>();
        for (PurchaseOrder p : purchases) {
            rows.add(new String[]{
                    p.getPoNumber(),
                    p.getSupplier().getCompanyName(),
                    String.format("₱%.2f", p.getTotalAmount()),
                    String.valueOf(p.getOrderDate())
            });
        }

        ByteArrayInputStream pdf = generatePdf(
                "Purchase Report",
                new String[]{"PO Number", "Supplier", "Total", "Date"},
                rows
        );

        HttpHeaders headers = new HttpHeaders();
        headers.add("Content-Disposition", "inline; filename=purchases.pdf");
        return ResponseEntity.ok().headers(headers).contentType(MediaType.APPLICATION_PDF).body(pdf.readAllBytes());
    }
}
