package com.group7.KuraStockApi.dto;

import java.time.LocalDate;

import com.fasterxml.jackson.annotation.JsonFormat;

public class StockOutRequest {
    @JsonFormat(pattern = "yyyy-MM-dd")
    private LocalDate transactionDate;
    private String notes;

    public LocalDate getTransactionDate() { return transactionDate; }
    public void setTransactionDate(LocalDate transactionDate) { this.transactionDate = transactionDate; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}
