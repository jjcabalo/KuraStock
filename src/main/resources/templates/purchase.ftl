<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Purchase</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/purchase.css">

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
                    <a href="/stocks"><img src="/images/stocks_i.svg" alt="">Stocks</a>
                    <a href="/suppliers"><img src="/images/suppliers_i.svg" alt="">Suppliers</a>
                    <a href="/categories"><img src="/images/categories_i.svg" alt="">Categories</a>
                    <a href="/sales"><img src="/images/sales_i.svg" alt="">Sales</a>
                    <a href="/purchase" class="active"><img src="/images/purchase_i.svg" alt="">Purchase</a>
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
                    <img src="/images/purchase_i_circle.svg" class="home-icon" alt="">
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
                <div class="purchase-header">
                    <h1>Purchase Order</h1>
                    <button class="open-lowstock-btn">
                        <img src="/images/add_i.svg" alt="Add Sale">
                    </button>
                </div>
                <p>Add to view low stock and create purchase order.</p>
                
                <!--
                <div class="cards">
                    <div class="card peach">
                        <img src="/images/total_products_i.svg" alt="">
                        <h2>1234</h2>
                        <h3>Below Minimum</h3>
                        <p>Total count of products</p>
                    </div>
                    <div class="card pink">
                        <img src="/images/low_stock_items_i.svg" alt="">
                        <h2>300</h2>
                        <h3>No Stock Items</h3>
                        <p>Needs Attention</p>
                    </div>
                    <div class="card green">
                        <img src="/images/total_inventory_value_i.svg" alt="">
                        <h2>300</h2>
                        <h3>Above Minimum</h3>
                        <p>Above minimum product summation</p>
                    </div>
                    <div class="card purple">
                        <img src="/images/number_of_orders_today_i.svg" alt="">
                        <h2>8</h2>
                        <h3>Number of Orders Made</h3>
                        <p>Displaying total number of orders made...</p>
                    </div>
                </div>
                -->

                <div class="purchase-card">
                    <div class="search-bar">
                        <input type="text" placeholder="Search purchase orders...">
                        <img src="/images/search_i.svg" class="search-icon" alt="Search">
                    </div>

                    <div class="table-wrapper">
                        <table class="purchase-table">
                            <thead>
                                <tr>
                                    <th>PO NUMBER</th>
                                    <th>SUPPLIER</th>
                                    <th>ORDER DATE</th>
                                    <th>ITEM LIST</th>
                                    <th>UNIT PRICE</th>
                                    <th>TOTAL AMOUNT</th>
                                    <th>ACTIONS</th>
                                </tr>
                            </thead>
                            <tbody>
                            <#if purchaseOrderList?? && (purchaseOrderList?size > 0)>
                                <#list purchaseOrderList as po>
                                    <tr>
                                        <td>${po.poNumber}</td>
                                        <td>${po.supplier.companyName}</td>
                                        <td>${po.orderDate}</td>
                                        <td>
                                            <#list po.items as item>
                                                ${item.product.productName}<#if item_has_next>, </#if>
                                            </#list>
                                        </td>
                                        <td>
                                            <#list po.items as item>
                                                ₱${item.unitPrice?string["#,##0.00"]}<#if item_has_next>, </#if>
                                            </#list>
                                        </td>
                                        <td>₱${po.totalAmount?string["#,##0.00"]}</td>
                                        <td class="actions">
                                        <!-- View and Delete buttons
                                            <img src="/images/view_i.svg" alt="View" class="view-btn" data-id="${po.id}">
                                            -->
                                            <img src="/images/delete_i.svg" alt="Delete" class="delete-btn" data-id="${po.id}">
                                        </td>
                                    </tr>
                                </#list>
                            <#else>
                                <tr>
                                    <td colspan="7" style="text-align:center; color:#999;">No purchase orders found.</td>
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

<!-- LOW STOCK PRODUCTS MODAL -->
<div class="purchase-overlay" id="lowStockModal">
    <div class="purchase-box">
        <div class="logout-icon">!</div>
        <h2>Low Stock Products</h2>
        <p>These products are running low — consider restocking soon.</p>

        <div class="lowstock-list">

            <div class="lowstock-item">
                <div class="item-info">
                    <img src="/images/alert_i.svg" alt="">
                    <div>
                        <strong>Product Name (SKU-1000)</strong>
                        <span>Current Stock: 8 | Minimum Stock: 21 | Reorder Quantity: 145</span>
                    </div>
                </div>
                <button class="cart-btn">
                    <img src="/images/purchase_i_circle.svg" alt="Add to Purchase Order">
                </button>
            </div>

            <div class="lowstock-item">
                <div class="item-info">
                    <img src="/images/alert_i.svg" alt="">
                    <div>
                        <strong>Product Name (SKU-1001)</strong>
                        <span>Current Stock: 8 | Minimum Stock: 21 | Reorder Quantity: 145</span>
                    </div>
                </div>
                <button class="cart-btn">
                    <img src="/images/purchase_i_circle.svg" alt="Add to Purchase Order">
                </button>
            </div>

        </div>

        <div class="purchase-buttons single">
            <button type="button" class="cancel-btn">Back</button>
        </div>
    </div>
</div>


<!-- ADD PURCHASE ORDER MODAL -->
<div class="purchase-overlay" id="addPurchaseModal">
  <div class="purchase-box">
    <div class="logout-icon">!</div>
    <h2>Add Purchase Order</h2>
    <p>Generate a purchase order to restock items from suppliers.</p>

    <form id="addPurchaseForm" class="purchase-form">
      <!-- Supplier -->
      <select id="supplierSelect" required>
        <option value="" disabled selected>Select supplier</option>
        <#list suppliers as supplier>
          <option value="${supplier.id}">${supplier.companyName}</option>
        </#list>
      </select>

      <!-- Order Date -->
      <input type="date" id="orderDate" required>

      <!-- Add Items -->
      <div class="item-input">
        <select id="productSelect">
          <option value="" disabled selected>Select item</option>
          <#list products as product>
            <option value="${product.id}" data-price="${product.unitPrice?c}">
            ${product.productName}
            </option>
          </#list>
        </select>
        <input type="number" id="itemQuantity" placeholder="Quantity" min="1">
        <button type="button" class="add-item-btn">+</button>
      </div>

      <!-- Item list -->
      <div class="item-list" id="purchaseItemList">No items added yet.</div>

      <!-- Total -->
      <div class="amount-field">
        <input type="text" id="totalAmount" placeholder="Total Amount" readonly>
      </div>

      <div class="purchase-buttons">
        <button type="button" class="cancel-btn">Cancel</button>
        <button type="submit" class="add-btn">Add</button>
      </div>
    </form>
  </div>
</div>

<!-- VIEW PURCHASE ORDER MODAL -->
<div class="purchase-overlay" id="viewPurchaseModal">
  <div class="purchase-box">
    <div class="logout-icon">!</div>
    <h2>View Purchase Order</h2>
    <p>Review your submitted purchase order details below.</p>

    <form class="purchase-form">
      <input type="text" id="viewSupplierName" readonly>

      <input type="date" id="viewOrderDate" readonly>

      <div class="item-list" id="viewItemList"></div>

      <input type="text" id="viewTotalAmount" class="amount-field" readonly>

      <div class="purchase-buttons single">
        <button type="button" class="cancel-btn">Go Back</button>
      </div>
    </form>
  </div>
</div>

<!-- DELETE PURCHASE ORDER MODAL -->
<div class="logout-overlay" id="deleteSalesModal">
  <div class="logout-box">
    <div class="logout-icon">!</div>
    <h2>Delete Purchase Order?</h2>
    <p>This action cannot be undone. Are you sure you want to proceed?</p>

    <form id="deletePurchaseForm" method="post">
      <input type="hidden" id="deletePurchaseId" name="id">
      <div class="logout-buttons">
        <button type="button" class="cancel-btn">Cancel</button>
        <button type="submit" class="confirm-btn">Delete</button>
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
        const openModal = (modal) => modal?.classList.add("active");
        const closeModal = (modal) => modal?.classList.remove("active");

        // ===== Logout Modal =====
        const logoutBtn = document.querySelector(".logout");
        const logoutModal = document.getElementById("logoutModal");
        const logoutCancelBtn = logoutModal?.querySelector(".cancel-btn");

        if (logoutBtn && logoutModal && logoutCancelBtn) {
            logoutBtn.addEventListener("click", (e) => {
                e.preventDefault();
                openModal(logoutModal);
            });

            logoutCancelBtn.addEventListener("click", () => closeModal(logoutModal));

            // Close when clicking outside
            logoutModal.addEventListener("click", (e) => {
                if (e.target === logoutModal) closeModal(logoutModal);
            });
        }

        // ===== Sales Modals =====
        const addModal = document.getElementById("addSalesModal");
        const viewModal = document.getElementById("viewSalesModal");
        const addBtn = document.querySelector(".add-btn");
        const viewIcons = document.querySelectorAll(".view-sale");
        const cancelBtns = document.querySelectorAll(".cancel-btn");

        // Open Add Sales Modal
        if (addBtn && addModal) {
            addBtn.addEventListener("click", () => openModal(addModal));
        }

        // Open View Sales Modal
        if (viewIcons.length && viewModal) {
            viewIcons.forEach(icon =>
                icon.addEventListener("click", () => openModal(viewModal))
            );
        }

        // Close all modals on Cancel
        cancelBtns.forEach(btn => {
            btn.addEventListener("click", () => {
                document.querySelectorAll(".logout-overlay, .sales-overlay")
                    .forEach(overlay => closeModal(overlay));
            });
        });

        // Click outside to close (for all overlays)
        document.querySelectorAll(".logout-overlay, .sales-overlay").forEach(overlay => {
            overlay.addEventListener("click", (e) => {
                if (e.target === overlay) closeModal(overlay);
            });
        });
    });
</script>

<#noparse>
<script>
window.addEventListener("pageshow", (event) => {
  if (event.persisted) window.location.reload();
});

document.addEventListener("DOMContentLoaded", () => {
  const addPurchaseModal = document.getElementById("addPurchaseModal");
  const viewPurchaseModal = document.getElementById("viewPurchaseModal");
  const deleteModal = document.getElementById("deleteSalesModal");

  const addBtn = document.querySelector(".open-lowstock-btn");
  const addItemBtn = document.querySelector(".add-item-btn");
  const purchaseItemList = document.getElementById("purchaseItemList");
  const totalAmountField = document.getElementById("totalAmount");
  const addPurchaseForm = document.getElementById("addPurchaseForm");
  const deleteForm = document.getElementById("deletePurchaseForm");
  const deletePurchaseId = document.getElementById("deletePurchaseId");
  const cancelBtns = document.querySelectorAll(".cancel-btn");
  const deleteBtns = document.querySelectorAll(".delete-btn");

  let items = [];

  // ======== OPEN ADD MODAL ========
  if (addBtn && addPurchaseModal) {
    addBtn.addEventListener("click", () => addPurchaseModal.classList.add("active"));
  }

  // ======== ADD ITEM ========
  if (addItemBtn) {
    addItemBtn.addEventListener("click", () => {
      const productSelect = document.getElementById("productSelect");
      const qtyField = document.getElementById("itemQuantity");

      const productId = productSelect.value;
      const productName = productSelect.options[productSelect.selectedIndex]?.text;
      const price = parseFloat(productSelect.selectedOptions[0]?.dataset.price || 0);
      const quantity = parseInt(qtyField.value || 0);

      if (!productId || quantity <= 0) {
        alert("⚠️ Please select an item and enter a valid quantity.");
        return;
      }

      const lineTotal = price * quantity;

      items.push({
        productId,
        productName,
        unitPrice: price,
        quantity,
        lineTotal
      });

      purchaseItemList.innerHTML = items.map(
        i => `${i.productName} [${i.quantity}] - ₱${i.unitPrice.toLocaleString("en-PH", {minimumFractionDigits: 2})} x ${i.quantity} = ₱${i.lineTotal.toLocaleString("en-PH", {minimumFractionDigits: 2})}`
      ).join("<br>");

      const total = items.reduce((sum, i) => sum + i.lineTotal, 0);
      totalAmountField.value = `₱ ${total.toLocaleString("en-PH", {minimumFractionDigits: 2})}`;

      qtyField.value = "";
      productSelect.value = "";
    });
  }

  // ======== SUBMIT PURCHASE ORDER ========
  if (addPurchaseForm) {
    addPurchaseForm.addEventListener("submit", async (e) => {
      e.preventDefault();

      const supplierId = document.getElementById("supplierSelect").value;
      const orderDate = document.getElementById("orderDate").value;
      const totalAmount = items.reduce((sum, i) => sum + i.lineTotal, 0);

      if (!supplierId || !orderDate || items.length === 0) {
        alert("⚠️ Please fill in all fields and add at least one item.");
        return;
      }

      try {
        const res = await fetch("/api/purchase", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ supplierId, orderDate, totalAmount, items })
        });

        if (res.ok) {
          alert("✅ Purchase order added successfully!");
          window.location.reload();
        } else {
          const data = await res.json();
          alert("❌ " + (data.error || "Failed to add purchase order."));
        }
      } catch (err) {
        console.error(err);
        alert("❌ Server error while saving purchase order.");
      }
    });
  }

  // ======== VIEW PURCHASE ORDER ========
  document.querySelectorAll(".view-btn").forEach(btn => {
    btn.addEventListener("click", async () => {
      const id = btn.dataset.id;
      try {
        const res = await fetch(`/api/purchase/${id}`);
        if (!res.ok) throw new Error("Failed to fetch purchase order");
        const po = await res.json();

        document.getElementById("viewSupplierName").value = po.supplier.companyName;
        document.getElementById("viewOrderDate").value = po.orderDate;
        document.getElementById("viewTotalAmount").value =
          `₱ ${po.totalAmount.toLocaleString("en-PH", { minimumFractionDigits: 2 })}`;

        const viewItemList = document.getElementById("viewItemList");
        if (po.items && po.items.length > 0) {
          viewItemList.innerHTML = po.items.map(
            i => `${i.product.productName} - ₱${i.unitPrice.toLocaleString("en-PH", { minimumFractionDigits: 2 })} × ${i.quantity} = ₱${i.totalPrice.toLocaleString("en-PH", { minimumFractionDigits: 2 })}`
          ).join("<br>");
        } else {
          viewItemList.innerHTML = "<i>No items found.</i>";
        }

        viewPurchaseModal.classList.add("active");
      } catch (err) {
        console.error(err);
        alert("❌ Failed to load purchase order details.");
      }
    });
  });

  // ======== DELETE PURCHASE ORDER ========
  deleteBtns.forEach(btn => {
    btn.addEventListener("click", (e) => {
      e.stopPropagation();
      const id = btn.dataset.id;
      deletePurchaseId.value = id;
      deleteModal.classList.add("active");
    });
  });

  deleteForm.addEventListener("submit", async (e) => {
    e.preventDefault();
    const id = deletePurchaseId.value;

    try {
      const res = await fetch("/api/purchase/delete", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: new URLSearchParams({ id })
      });

      const data = await res.json();
      if (res.ok) {
        alert("✅ " + (data.message || "Purchase order deleted successfully."));
        window.location.reload();
      } else {
        alert("❌ " + (data.error || "Cannot delete purchase order."));
      }
    } catch (err) {
      console.error(err);
      alert("❌ Server error while deleting purchase order.");
    }
  });

  // ======== CLOSE MODALS ========
  cancelBtns.forEach(btn => {
    btn.addEventListener("click", () => {
      [addPurchaseModal, viewPurchaseModal, deleteModal].forEach(m => {
        if (m) m.classList.remove("active");
      });
    });
  });

  document.querySelectorAll(".purchase-overlay, .logout-overlay").forEach(overlay => {
    overlay.addEventListener("click", (e) => {
      if (e.target === overlay) overlay.classList.remove("active");
    });
  });
});
</script>
</#noparse>