<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Stocks</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/stocks.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Ultra&display=swap"
        rel="stylesheet">

    <!-- Favicon -->
    <link rel="icon" type="image/svg+xml" href="/images/logo_h_i.svg">
</head>

<body>
    <div class="container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-top">
                <div class="logo">
                    <img src="/images/logo_short.svg" alt="KuroStock Logo">
                </div>
                <nav class="nav">
                    <a href="/dashboard"><img src="/images/dashboard_i.svg" alt="">Dashboard</a>
                    <a href="/products"><img src="/images/products_i.svg" alt="">Products</a>
                    <a href="/stocks" class="active"><img src="/images/stocks_i.svg" alt="">Stocks</a>
                    <a href="/suppliers"><img src="/images/suppliers_i.svg" alt="">Suppliers</a>
                    <a href="/categories"><img src="/images/categories_i.svg" alt="">Categories</a>
                    <a href="/sales"><img src="/images/sales_i.svg" alt="">Sales</a>
                    <a href="/purchase"><img src="/images/purchase_i.svg" alt="">Purchase</a>
                    <a href="/reports"><img src="/images/reports_i.svg" alt="">Reports</a>
                    <a href="/settings"><img src="/images/settings_i.svg" alt="">Settings</a>
                </nav>
            </div>
            <a href="#" class="logout"><img src="/images/logout_i.svg" alt="">Log Out</a>
        </aside>

        <!-- Main Dashboard -->
        <main class="main">
            <header class="header">
                <div class="search-area">
                    <img src="/images/stocks_i_circle.svg" class="home-icon" alt="">
                    <div class="search-bar">
                        <input type="text" placeholder="Search anything">
                        <img src="/images/search_i.svg" class="search-icon" alt="">
                    </div>
                </div>
                <div class="welcome">
                    <img src="/images/welcome_admin.svg" alt="Welcome Admin">
                </div>
            </header>

            <section class="dashboard-section">
                <div class="stocks-header">
                    <h1>Stock Management</h1>
                    <button class="add-btn stock-in-btn"><img src="/images/stock_in_i.svg"></button>
                    <button class="add-btn stock-out-btn"><img src="/images/stock_out_i.svg" alt="Stock Out"></button>
                </div>
                <p>Manage stock in and stock out.</p>

                <!-- Stock Management Tabs -->
                <div class="stock-tabs">
                    <button class="tab-btn active" id="stockInBtn">
                        <img src="/images/stock_in_i_y.svg" alt=""> Stock In
                    </button>
                    <button class="tab-btn" id="stockOutBtn">
                        <img src="/images/stock_out_i_y.svg" alt=""> Stock Out
                    </button>
                </div>

                <!-- Stock In Table -->
                <div class="stock-table" id="stockInTable">
                    <div class="table-search">
                        <input id="stockInSearch" type="text" placeholder="Search stock movements...">
                        <img src="/images/search_i.svg" alt="">
                    </div>

                    <script>
                      document.addEventListener("DOMContentLoaded", () => {
                        const attachSearch = (input, tbody) => {
                          if (!input || !tbody) return;
                          input.addEventListener("input", () => {
                            const q = input.value.trim().toLowerCase();
                            const rows = Array.from(tbody.querySelectorAll("tr"));

                            rows.forEach(row => {
                              const text = Array.from(row.cells).map(c => c.textContent.trim().toLowerCase()).join(" ");
                              row.style.display = q === "" || text.includes(q) ? "" : "none";
                            });

                            const visible = rows.some(r => r.style.display !== "none");
                            const noResult = tbody.querySelector(".no-results-row");
                            if (!visible && !noResult) {
                              const cols = tbody.parentElement.querySelector("thead tr").cells.length || 1;
                              const tr = document.createElement("tr");
                              tr.className = "no-results-row";
                              tr.innerHTML = '<td colspan="' + cols + '" style="text-align:center;">No records found.</td>';
                              tbody.appendChild(tr);
                            } else if (visible && noResult) {
                              noResult.remove();
                            }
                          });
                        };

                        // Stock In
                        const stockInInput = document.getElementById("stockInSearch");
                        const stockInTbody = document.querySelector("#stockInTable .product-table tbody");
                        attachSearch(stockInInput, stockInTbody);

                        // Stock Out (search input lives in the other panel)
                        const stockOutInput = document.querySelector("#stockOutTable .table-search input");
                        const stockOutTbody = document.querySelector("#stockOutTable .product-table tbody");
                        attachSearch(stockOutInput, stockOutTbody);
                      });
                    </script>

                    <script>
                      document.addEventListener("DOMContentLoaded", () => {
                        const container = document.getElementById("stockInTable");
                        if (!container) return;

                        const input = container.querySelector("#stockInSearch");
                        const tbody = container.querySelector(".product-table tbody");
                        if (!input || !tbody) return;

                        input.addEventListener("input", () => {
                          const q = input.value.trim().toLowerCase();
                          const rows = Array.from(tbody.querySelectorAll("tr"));

                          rows.forEach(row => {
                            // combine all cell text for simple full-row search
                            const text = Array.from(row.cells).map(c => c.textContent.trim().toLowerCase()).join(" ");
                            row.style.display = q === "" || text.includes(q) ? "" : "none";
                          });

                          // show "no results" row if nothing visible
                          let visible = rows.some(r => r.style.display !== "none");
                          let noResult = tbody.querySelector(".no-results-row");
                          if (!visible && !noResult) {
                            const tr = document.createElement("tr");
                            tr.className = "no-results-row";
                            tr.innerHTML = '<td colspan="6" style="text-align:center;">No records found.</td>';
                            tbody.appendChild(tr);
                          } else if (visible && noResult) {
                            noResult.remove();
                          }
                        });
                      });
                    </script>

                    <div class="table-wrapper">
                        <table class="product-table">
                            <thead>
                                <tr>
                                    <th>PO NUMBER</th>
                                    <th>SUPPLIER</th>
                                    <th>TRANSACTION DATE</th>
                                    <th>ITEM LIST</th>
                                    <th>TOTAL PRICE</th>
                                    <th>ADDITIONAL NOTES</th>
                                </tr>
                            </thead>
<tbody>
  <#if stockInList?? && stockInList?has_content>
      <#list stockInList as sold>
          <tr>
              <td>${sold.purchaseOrder.poNumber}</td>
              <td>${sold.purchaseOrder.supplier.companyName}</td>
              <td>${sold.transactionDate}</td>
              <td>
                  <#list sold.purchaseOrder.items as item>
                      ${item.product.productName}<#if item_has_next>, </#if>
                  </#list>
              </td>
              <td>₱${sold.purchaseOrder.totalAmount?string["#,##0.00"]}</td>
              <td>
                  <#if sold.additionalNotes?has_content>
                      ${sold.additionalNotes}
                  <#else>
                      No additional notes.
                  </#if>
              </td>
          </tr>
      </#list>
  <#else>
      <tr>
          <td colspan="6" style="text-align:center;">No stock-in records found.</td>
      </tr>
  </#if>
</tbody>
                        </table>
                    </div>
                </div>

                <!-- Stock Out Table -->
                <div class="stock-table hidden" id="stockOutTable">
                    <div class="table-search">
                        <input type="text" placeholder="Search stock movements...">
                        <img src="/images/search_i.svg" alt="">
                    </div>

                    <div class="table-wrapper">
                        <table class="product-table">
                            <thead>
                                <tr>
                                    <th>SO NUMBER</th>
                                    <th>CUSTOMER NAME</th>
                                    <th>CONTACT NO.</th>
                                    <th>TRANSACTION DATE</th>
                                    <th>ITEM LIST</th>
                                    <th>TOTAL PRICE</th>
                                    <th>ADDITIONAL NOTES</th>
                                </tr>
                            </thead>
                            <tbody>
                                <#list stockOutList as stockOut>
                                    <tr>
                                        <td>${stockOut.salesOrder.soNumber}</td>
                                        <td>${stockOut.salesOrder.customerName}</td>
                                        <td>${stockOut.salesOrder.contactNo}</td>
                                        <td>${stockOut.transactionDate}</td>
                                        <td>
                                            <#list stockOut.salesOrder.items as item>
                                                ${item.product.productName} (x${item.quantity})<br>
                                            </#list>
                                        </td>
                                        <td>₱${stockOut.salesOrder.totalPrice?string["#,##0.00"]}</td>
                                        <td>${stockOut.additionalNotes!""}</td>
                                    </tr>
                                </#list>

                                <#if stockOutList?size == 0>
                                    <tr>
                                        <td colspan="7" style="text-align:center;">No stock-out records found.</td>
                                    </tr>
                                </#if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </main>
    </div>
</body>

<!-- Logout Modal (hidden by default) -->
<div class="logout-overlay" id="logoutModal">
    <div class="logout-box" onclick="event.stopPropagation();">
        <div class="logout-icon">!</div>
        <h2>Logout account?</h2>
        <div class="logout-buttons">
            <button type="button" class="cancel-btn">Cancel</button>
            <form id="logoutForm" action="/logout" method="post" style="display:inline;">
                <button type="submit" class="logout-btn">Logout</button>
            </form>
        </div>
    </div>
</div>

<!-- STOCK IN MODAL -->
<div class="purchase-overlay" id="stockInModal">
    <div class="purchase-box">
        <div class="purchase-icon">!</div>
        <h2>Record Stock In</h2>
        <p>Record newly received items to increase your current stock levels.</p>

        <form class="purchase-form" id="stockInForm">
            <select id="purchaseOrderSelect" name="purchaseOrderId" required>
                <option value="">Select Purchase Order</option>
                <#if purchaseOrders?has_content>
                    <#list purchaseOrders as po>
                        <option value="${po.id}"
                                data-supplier="${po.supplier.companyName!''}"
                                data-total="₱${po.totalAmount?string['#,##0.00']!''}"
                                data-items="<#list po.items as item>${item.product.productName}<#if item_has_next>, </#if></#list>">
                            ${po.poNumber!''}
                        </option>
                    </#list>
                <#else>
                    <option value="" disabled>No purchase orders available</option>
                </#if>
            </select>

            <input type="text" id="supplierField" placeholder="Supplier" readonly>
            <input type="date" id="transactionDate" name="transactionDate" required>

            <div class="item-list" id="itemList">Select a purchase order to view items.</div>

            <div class="amount-field">
                <input type="text" id="totalPriceField" placeholder="Total Price" readonly>
            </div>

            <input type="text" id="notesField" name="additionalNotes" placeholder="Enter additional notes">

            <div class="purchase-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="add-btn">Stock In</button>
            </div>
        </form>
    </div>
</div>

<!-- STOCK OUT MODAL -->
<div class="purchase-overlay" id="stockOutModal">
  <div class="purchase-box">
    <div class="purchase-icon">!</div>
    <h2>Record Stock Out</h2>
    <p>Log outgoing items to track products leaving your inventory.</p>

    <form id="stockOutForm" class="purchase-form">
      <input type="hidden" id="stockOutSalesOrderId">

      <!-- 🟡 Dropdown for selecting Sales Order -->
      <select id="stockOutSalesOrderSelect">
        <option value="">-- Select Sales Order --</option>
      </select>

      <input type="text" id="stockOutSONumber" placeholder="Sales Order Number" readonly>
      <input type="text" id="stockOutCustomerName" placeholder="Customer Name" readonly>
      <input type="text" id="stockOutContactNo" placeholder="Customer Contact" readonly>
      <input type="date" id="stockOutDate">

      <div id="stockOutItemList" class="item-list"></div>

      <div class="amount-field">
        <input type="text" id="stockOutTotal" placeholder="Total Price" readonly>
      </div>

      <input type="text" id="stockOutNotes" placeholder="Enter additional notes">

      <div class="purchase-buttons">
        <button type="button" class="cancel-btn">Cancel</button>
        <button type="submit" class="add-btn">Stock Out</button>
      </div>
    </form>
  </div>
</div>


</html>

<script>
window.addEventListener("pageshow", function (event) {
    if (event.persisted) {
        window.location.reload();
    }
});
</script>

<script>
    document.addEventListener("DOMContentLoaded", () => {
        // ===== Helper Functions =====
        const openModal = (id) => {
            const modal = document.getElementById(id);
            if (modal) modal.classList.add('active');
        };

        const closeModal = (id) => {
            const modal = document.getElementById(id);
            if (modal) modal.classList.remove('active');
        };

        // ===== Logout Modal =====
        const logoutBtn = document.querySelector('.logout');
        const logoutModal = document.getElementById('logoutModal');
        const logoutCancelBtn = logoutModal?.querySelector('.cancel-btn');

        if (logoutBtn && logoutModal && logoutCancelBtn) {
            logoutBtn.addEventListener('click', (e) => {
                e.preventDefault();
                logoutModal.classList.add('active');
            });

            logoutCancelBtn.addEventListener('click', () => {
                logoutModal.classList.remove('active');
            });
        }

        // ===== Stock In / Stock Out Tabs =====
        const stockInBtn = document.getElementById("stockInBtn");
        const stockOutBtn = document.getElementById("stockOutBtn");
        const stockInTable = document.getElementById("stockInTable");
        const stockOutTable = document.getElementById("stockOutTable");

        if (stockInBtn && stockOutBtn && stockInTable && stockOutTable) {
            stockInBtn.addEventListener("click", () => {
                stockInBtn.classList.add("active");
                stockOutBtn.classList.remove("active");
                stockInTable.classList.remove("hidden");
                stockOutTable.classList.add("hidden");
            });

            stockOutBtn.addEventListener("click", () => {
                stockOutBtn.classList.add("active");
                stockInBtn.classList.remove("active");
                stockOutTable.classList.remove("hidden");
                stockInTable.classList.add("hidden");
            });
        }

        // ===== Stock In / Out Modals =====
        const stockInModal = document.getElementById('stockInModal');
        const stockOutModal = document.getElementById('stockOutModal');
        const stockInBtnIcon = document.querySelector('.stock-in-btn');
        const stockOutBtnIcon = document.querySelector('.stock-out-btn');
        const cancelButtons = document.querySelectorAll('.cancel-btn');

        // Open Stock In Modal
        if (stockInBtnIcon && stockInModal) {
            stockInBtnIcon.addEventListener('click', (e) => {
                e.preventDefault();
                stockInModal.classList.add('active');
            });
        }

        // Open Stock Out Modal
        if (stockOutBtnIcon && stockOutModal) {
            stockOutBtnIcon.addEventListener('click', (e) => {
                e.preventDefault();
                stockOutModal.classList.add('active');
            });
        }

        // Close Modals on Cancel
        cancelButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                document.querySelectorAll('.modal, .product-overlay, .logout-modal')
                    .forEach(modal => modal.classList.remove('active'));

                if (stockInModal) stockInModal.classList.remove('active');
                if (stockOutModal) stockOutModal.classList.remove('active');
                if (logoutModal) logoutModal.classList.remove('active');
            });
        });
    });
</script>

<#noparse>
<script>
document.addEventListener("DOMContentLoaded", () => {
  const stockOutModal = document.getElementById("stockOutModal");
  const cancelBtn = stockOutModal.querySelector(".cancel-btn");
  const form = document.getElementById("stockOutForm");
  const select = document.getElementById("stockOutSalesOrderSelect");

  // 🟢 Load all sales orders into dropdown
  async function loadSalesOrders() {
    try {
      const res = await fetch("/api/sales/all");
      const orders = await res.json();

      select.innerHTML = '<option value="">-- Select Sales Order --</option>';
      orders.forEach(order => {
        const opt = document.createElement("option");
        opt.value = order.id;
        opt.textContent = `${order.soNumber} - ${order.customerName}`;
        select.appendChild(opt);
      });
    } catch (err) {
      console.error("Failed to load sales orders", err);
    }
  }

  // 🟡 When a sales order is selected
  select.addEventListener("change", async (e) => {
    const orderId = e.target.value;
    if (!orderId) return;

    try {
      const res = await fetch(`/api/sales/${orderId}`);
      if (!res.ok) throw new Error("Failed to fetch sales order");
      const order = await res.json();

      document.getElementById("stockOutSalesOrderId").value = order.id;
      document.getElementById("stockOutSONumber").value = order.soNumber;
      document.getElementById("stockOutCustomerName").value = order.customerName;
      document.getElementById("stockOutContactNo").value = order.contactNo;
      document.getElementById("stockOutDate").value = new Date().toISOString().split('T')[0];
      document.getElementById("stockOutTotal").value = `₱${order.totalPrice.toFixed(2)}`;

      const itemList = order.items.map(item =>
        `${item.product.productName} — Qty: ${item.quantity} — ₱${item.price.toFixed(2)}`
      ).join("<br>");
      document.getElementById("stockOutItemList").innerHTML = itemList;
    } catch (err) {
      alert("⚠️ Failed to load sales order details.");
      console.error(err);
    }
  });

  // 🟢 Open modal when clicking a stock-out button
  document.querySelectorAll(".stock-out-btn").forEach(btn => {
    btn.addEventListener("click", () => {
      loadSalesOrders();
      stockOutModal.classList.add("active");
    });
  });

  // 🔸 Cancel button
  cancelBtn.addEventListener("click", () => {
    stockOutModal.classList.remove("active");
  });

  // 🟢 Submit Stock Out
  form.addEventListener("submit", async (e) => {
    e.preventDefault();

    const id = document.getElementById("stockOutSalesOrderId").value;
    const notes = document.getElementById("stockOutNotes").value;
    const date = document.getElementById("stockOutDate").value;

    if (!id || !date) {
      alert("⚠️ Please select a sales order and date.");
      return;
    }

    try {
      const res = await fetch(`/api/stockout/${id}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ transactionDate: date, notes: notes })
      });

      if (res.ok) {
        alert("✅ Stock out recorded successfully!");
        stockOutModal.classList.remove("active");
        location.reload();
      } else {
        const msg = await res.text();
        alert("❌ Error: " + msg);
      }
    } catch (err) {
      console.error(err);
      alert("⚠️ Server error.");
    }
  });
});
</script>
</#noparse>

<#noparse>
<script>
document.addEventListener("DOMContentLoaded", () => {
  const stockInModal = document.getElementById("stockInModal");
  const stockInForm = document.getElementById("stockInForm");
  const cancelBtns = stockInModal.querySelectorAll(".cancel-btn");

  // --- Open modal (optional trigger button) ---
  const openBtn = document.getElementById("openStockInBtn");
  if (openBtn) {
    openBtn.addEventListener("click", () => stockInModal.classList.add("active"));
  }

  // --- Close modal ---
  cancelBtns.forEach(btn => btn.addEventListener("click", () => stockInModal.classList.remove("active")));
  stockInModal.addEventListener("click", e => {
    if (e.target === stockInModal) stockInModal.classList.remove("active");
  });

  // --- Dropdown dynamic reflection ---
  const purchaseSelect = document.getElementById("purchaseOrderSelect");
  const supplierField = document.getElementById("supplierField");
  const totalPriceField = document.getElementById("totalPriceField");
  const itemList = document.getElementById("itemList");

  purchaseSelect.addEventListener("change", () => {
    const selected = purchaseSelect.selectedOptions[0];
    if (selected && selected.value) {
      supplierField.value = selected.dataset.supplier;
      totalPriceField.value = selected.dataset.total;
      itemList.textContent = selected.dataset.items;
    } else {
      supplierField.value = "";
      totalPriceField.value = "";
      itemList.textContent = "Select a purchase order to view items.";
    }
  });

  // --- Submit form ---
  stockInForm.addEventListener("submit", async e => {
    e.preventDefault();
    const formData = new FormData(e.target);
    const data = new URLSearchParams(formData);

    try {
      const res = await fetch("/api/stockin", {
        method: "POST",
        body: data
      });
      const result = await res.json();
      if (res.ok) {
        alert(result.message);
        window.location.reload();
      } else {
        alert(result.error);
      }
    } catch (err) {
      console.error(err);
      alert("❌ Server error while recording stock-in.");
    }
  });
});
</script>
</#noparse>