<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Sales</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/sales.css">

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
                    <a href="/sales" class="active"><img src="/images/sales_i.svg" alt="">Sales</a>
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
                    <img src="/images/sales_i_circle.svg" class="home-icon" alt="">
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
                <div class="sales-header">
                    <h1>Sales Order</h1>
                    <button class="add-btn">
                        <img src="/images/add_i.svg" alt="Add Sale">
                    </button>
                </div>
                <p>Manage customer orders.</p>

                <div class="sales-card">
                    <div class="search-bar">
                        <input id="salesSearch" type="text" placeholder="Search customer orders..." aria-label="Search customer orders">
                        <img src="/images/search_i.svg" class="search-icon" alt="Search" id="searchIcon">
                    </div>

<script>
document.addEventListener('DOMContentLoaded', () => {
    const input = document.getElementById('salesSearch');
    const tbody = document.querySelector('.sales-table tbody');
    const searchIcon = document.getElementById('searchIcon');
    if (!input || !tbody) return;

    const getRows = () => Array.from(tbody.querySelectorAll('tr'));

    const normalize = s => (s || '').toString().toLowerCase();

    let debounceTimer;
    const debounce = (fn, ms = 200) => {
        clearTimeout(debounceTimer);
        debounceTimer = setTimeout(fn, ms);
    };

    const performSearch = () => {
        const q = normalize(input.value);
        getRows().forEach(row => {
            // Combine relevant cell texts: SO#, customer, contact, date, items, price
            const texts = Array.from(row.querySelectorAll('td'))
                               .map(td => normalize(td.textContent))
                               .join(' ');
            row.style.display = q === '' || texts.indexOf(q) !== -1 ? '' : 'none';
        });
    };

    input.addEventListener('input', () => debounce(performSearch, 200));

    // UX: focus the input when clicking the icon, Escape clears
    searchIcon?.addEventListener('click', () => input.focus());
    input.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') {
            input.value = '';
            performSearch();
        }
    });
});
</script>

                    <div class="table-wrapper">
                        <table class="sales-table">
                            <thead>
                                <tr>
                                    <th>SO NUMBER</th>
                                    <th>CUSTOMER NAME</th>
                                    <th>CONTACT NO.</th>
                                    <th>SALES DATE</th>
                                    <th>ITEM LIST</th>
                                    <th>TOTAL PRICE</th>
                                    <th>ACTIONS</th>
                                </tr>
                            </thead>
                                <tbody>
                                    <#list salesList as sale>
                                        <tr>
                                            <td>${sale.soNumber}</td>
                                            <td>${sale.customerName}</td>
                                            <td>${sale.contactNo}</td>
                                            <td>${sale.salesDate}</td>
                                            <td>
                                                <#list sale.items as item>
                                                    ${item.product.productName} [${item.quantity}]<#if item_has_next>, </#if>
                                                </#list>
                                            </td>
                                            <td>₱${sale.totalPrice?string["#,##0.00"]}</td>
                                            <td class="actions">
                                                <img src="/images/view_i.svg" alt="View" class="view-sale" data-id="${sale.id}">
                                                <img src="/images/delete_i.svg" alt="Delete" class="delete-sale" data-id="${sale.id}">
                                            </td>
                                        </tr>
                                    </#list>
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

<!-- ADD SALES ORDER MODAL -->
<div class="logout-overlay" id="addSalesModal">
    <div class="logout-box sales-box">
        <div class="logout-icon">!</div>
        <h2>Add Sales Order</h2>
        <p>Create a new sales order to record customer purchases.</p>

        <form action="/sales/add" method="post" id="addSalesForm">
            <input type="text" name="customerName" placeholder="Enter customer name here" required>
            <input type="text" name="contactNo" placeholder="Enter customer contact number here" required>
            <input type="date" name="salesDate" required>

            <div class="item-select">
                <select name="productId" id="productSelect" required>
                    <#list productList as product>
                        <<option value="${product.id}" data-price="${product.unitPrice!0}">
                            ${product.productName} — ₱${product.unitPrice?string["#,##0.00"]}
                        </option>
                    </#list>
                </select>
                <input type="number" name="quantity" placeholder="0" min="1">
                <button type="button" class="add-item-btn">+</button>
            </div>

            <div class="item-list" id="selectedItems"></div>
            <input type="text" class="amount-field" id="totalPrice" name="totalPrice" placeholder="Total Price" readonly>

            <div class="sales-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="confirm-btn">Confirm</button>
            </div>
        </form>
    </div>
</div>

<!-- VIEW SALES ORDER MODAL -->
<div class="logout-overlay" id="viewSalesModal">
    <div class="logout-box sales-box">
        <div class="logout-icon">!</div>
        <h2>View Sales Order</h2>
        <p>Review and manage your existing sales orders here.</p>

        <form>
            <input type="text" placeholder="Enter customer name here" readonly>
            <input type="text" placeholder="Enter customer contact number here" readonly>
            <input type="date" readonly>

            <div class="item-list">Sinigang Mix [5] - ₱ 2234.31</div>
            <input type="text" placeholder="Total Price" readonly>
        </form>

        <div class="sales-buttons single">
            <button class="cancel-btn">Go Back</button>
        </div>
    </div>
</div>

<!-- DELETE SALES MODAL -->
<div class="logout-overlay" id="deleteSalesModal">
    <div class="logout-box">
        <div class="logout-icon">!</div>
        <h2>Delete Sales Order?</h2>
        <form id="deleteSalesForm" method="post">
            <input type="hidden" id="deleteSalesId" name="id">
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
document.querySelectorAll('.view-sale').forEach(btn => {
    btn.addEventListener('click', async () => {
        const saleId = btn.dataset.id;
        try {
            const response = await fetch(`/api/sales/${saleId}`);
            if (!response.ok) throw new Error('Sales order not found');

            const sale = await response.json();

            // Fill in basic info
            document.querySelector('#viewSalesModal input[placeholder="Enter customer name here"]').value = sale.customerName;
            document.querySelector('#viewSalesModal input[placeholder="Enter customer contact number here"]').value = sale.contactNo;
            document.querySelector('#viewSalesModal input[type="date"]').value = sale.salesDate;
            document.querySelector('#viewSalesModal input[placeholder="Total Price"]').value = `₱${sale.totalPrice.toFixed(2)}`;

            // Render item list properly
            const itemListDiv = document.querySelector('#viewSalesModal .item-list');
            itemListDiv.innerHTML = ""; // clear previous

            if (sale.items && sale.items.length > 0) {
                sale.items.forEach(i => {
                    const div = document.createElement("div");
                    div.textContent = `${i.product.productName} [${i.quantity}] - ₱${i.price.toFixed(2)}`;
                    itemListDiv.appendChild(div);
                });
            } else {
                itemListDiv.textContent = "No items found.";
            }

            // Show modal
            document.getElementById('viewSalesModal').classList.add('active');

        } catch (err) {
            console.error(err);
            alert("Error loading sales details.");
        }
    });
});

document.addEventListener("DOMContentLoaded", () => {
    const deleteModal = document.getElementById("deleteSalesModal");
    const deleteForm = document.getElementById("deleteSalesForm");
    const cancelBtn = deleteModal?.querySelector(".cancel-btn");
    const idField = document.getElementById("deleteSalesId");

    // Helper functions
    const openModal = (modal) => modal?.classList.add("active");
    const closeModal = (modal) => modal?.classList.remove("active");

    // Open delete modal when clicking the delete icon
    document.querySelectorAll(".delete-sale").forEach(btn => {
        btn.addEventListener("click", () => {
            const id = btn.dataset.id;
            document.getElementById("deleteSalesId").value = id;
            document.getElementById("deleteSalesModal").classList.add("active");
        });
    });

    // Cancel button closes modal
    cancelBtn?.addEventListener("click", () => closeModal(deleteModal));

    // When the user confirms deletion
    deleteForm?.addEventListener("submit", async (e) => {
        e.preventDefault();
        const id = idField.value;

        try {
            const res = await fetch(`/api/sales/${id}`, { method: "DELETE" });
            if (res.ok) {
                alert("✅ Sales order deleted successfully!");
                closeModal(deleteModal);
                location.reload();
            } else {
                alert("❌ Sales Order Processed. Cannot be Deleted.");
            }
        } catch (err) {
            console.error(err);
            alert("⚠️ Error connecting to server.");
        }
    });

    // Click outside modal to close
    deleteModal?.addEventListener("click", (e) => {
        if (e.target === deleteModal) closeModal(deleteModal);
    });
});
</script>
</#noparse>
<#noparse>
<script>
document.addEventListener("DOMContentLoaded", function () {
    const addItemBtn = document.querySelector(".add-item-btn");
    const productSelect = document.getElementById("productSelect");
    const quantityInput = document.querySelector("input[name='quantity']");
    const selectedItemsDiv = document.getElementById("selectedItems");
    const totalPriceInput = document.getElementById("totalPrice");

    let selectedItems = [];

    addItemBtn.addEventListener("click", function () {
        const productId = productSelect.value;
        const selectedOption = productSelect.options[productSelect.selectedIndex];
        const productName = selectedOption.text.split("—")[0].trim();

        // 🔥 FIX: clean up data-price before converting to number
        const rawPrice = selectedOption.dataset.price || "0";
        const price = Number(rawPrice.replace(/,/g, "").trim());

        const quantity = parseInt(quantityInput.value, 10);

        if (!quantity || quantity <= 0) {
            alert("Please enter a valid quantity.");
            return;
        }

        const existing = selectedItems.find(item => item.productId === productId);
        if (existing) {
            existing.quantity += quantity;
        } else {
            selectedItems.push({ productId, productName, quantity, price });
        }

        renderItems();
        quantityInput.value = "";
    });

    function renderItems() {
        selectedItemsDiv.innerHTML = "";

        let total = 0;
        selectedItems.forEach((item, index) => {
            const itemTotal = item.price * item.quantity;
            total += itemTotal;

            const div = document.createElement("div");
            div.classList.add("item-entry");
            div.innerHTML = `
                ${item.productName} — Qty: ${item.quantity}
                <button type="button" class="remove-btn" data-index="${index}">✖</button>
            `;
            selectedItemsDiv.appendChild(div);
        });

        totalPriceInput.value = `₱${total.toFixed(2)}`;

        // Remove item logic
        document.querySelectorAll(".remove-btn").forEach(btn => {
            btn.addEventListener("click", (e) => {
                const idx = e.target.dataset.index;
                selectedItems.splice(idx, 1);
                renderItems();
            });
        });
    }

    // Submit form with items
    document.getElementById("addSalesForm").addEventListener("submit", function (e) {
        e.preventDefault();

        if (selectedItems.length === 0) {
            alert("Please add at least one product.");
            return;
        }

        const formData = {
            customerName: this.customerName.value,
            contactNo: this.contactNo.value,
            salesDate: this.salesDate.value,
            items: selectedItems.map(item => ({
                product: { id: item.productId },
                quantity: item.quantity
            })),
            totalPrice: selectedItems.reduce((sum, item) => sum + item.price * item.quantity, 0)
        };

        fetch("/api/sales/create", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(formData)
        })
        .then(res => {
            if (!res.ok) throw new Error("Failed to create order");
            return res.json();
        })
        .then(() => {
            alert("Sales order created successfully!");
            location.reload();
        })
        .catch(err => {
            console.error(err);
            alert("Error creating sales order.");
        });
    });
});
</script>
</#noparse>