<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Products</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/products.css">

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
                    <a href="/products" class="active"><img src="/images/products_i.svg" alt="">Products</a>
                    <a href="/stocks"><img src="/images/stocks_i.svg" alt="">Stocks</a>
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
                    <img src="/images/products_i_circle.svg" class="home-icon" alt="">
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
                <div class="products-header">
                    <h1>Products</h1>
                    <button class="add-btn">
                        <img src="/images/add_i.svg" alt="Add Product">
                    </button>
                </div>
                <p>Manage your product inventory.</p>

                <div class="product-card">
                    <div class="search-bar">
                        <input id="productSearch" type="text" placeholder="Search products...">
                        <img src="/images/search_i.svg" class="search-icon" alt="Search">
                    </div>

                    <script>
                    // Simple client-side search: hides table rows that don't match the query
                    (function(){
                        const onReady = (fn) => {
                            if (document.readyState !== 'loading') fn();
                            else document.addEventListener('DOMContentLoaded', fn);
                        };

                        onReady(() => {
                            const input = document.getElementById('productSearch');
                            const tableBody = document.querySelector('.product-table tbody');

                            if (!input || !tableBody) return;

                            input.addEventListener('input', () => {
                                const q = input.value.trim().toLowerCase();
                                Array.from(tableBody.rows).forEach(row => {
                                    const text = row.textContent.toLowerCase();
                                    row.style.display = q === '' || text.includes(q) ? '' : 'none';
                                });
                            });
                        });
                    })();
                    </script>

                    <div class="table-wrapper">
                        <table class="product-table">
                            <thead>
                                <tr>
                                    <th>SKU NUMBER</th>
                                    <th>PRODUCT NAME</th>
                                    <th>CATEGORY</th>
                                    <th>IN-STOCK</th>
                                    <th>MINIMUM</th>
                                    <th>REORDER QUANTITY</th>
                                    <th>UNIT PRICE</th>
                                    <th>ACTIONS</th>
                                </tr>
                            </thead>
                            <tbody>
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

<!-- Add Product Modal -->
<div class="product-overlay" id="addProductModal">
    <div class="product-box">
        <div class="logout-icon">!</div>
        <h2>Add Product</h2>
        <p>Fill in the details below to add a new product to your inventory.</p>
        <input type="text" placeholder="Enter product name here">
        <input type="text" placeholder="Enter SKU number here">
        <select id="addCategorySelect">
            <option value="">Select category</option>
        </select>
        <input type="text" placeholder="Enter stock here">
        <input type="text" placeholder="Enter minimum stock required here">
        <input type="text" placeholder="Enter reorder quantity here">
        <input type="text" placeholder="Enter unit price here">
        <div class="product-buttons">
            <button class="cancel-btn">Cancel</button>
            <button class="confirm-btn">Confirm</button>
        </div>
    </div>
</div>

<!-- Edit Product Modal -->
<div class="product-overlay" id="editProductModal">
    <div class="product-box">
        <div class="logout-icon">!</div>
        <h2>Edit Product</h2>
        <p>Update the product information to keep your inventory accurate.</p>
        <input type="text" placeholder="Enter product name here">
        <input type="text" placeholder="Enter SKU number here">
        <select id="editCategorySelect">
            <option value="">Select category</option>
        </select>
        <input type="text" placeholder="Enter stock here">
        <input type="text" placeholder="Enter minimum stock required here">
        <input type="text" placeholder="Enter reorder quantity here">
        <input type="text" placeholder="Enter unit price here">
        <div class="product-buttons">
            <button class="cancel-btn">Cancel</button>
            <button class="confirm-btn">Confirm</button>
        </div>
    </div>
</div>

<!-- Delete Product Modal -->
<div class="product-overlay" id="deleteProductModal">
    <div class="product-box small">
        <div class="logout-icon">!</div>
        <h2>Delete Product</h2>
        <div class="product-buttons">
            <button class="cancel-btn">Cancel</button>
            <button class="delete-btn">Delete</button>
        </div>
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
        // --- Helper Functions ---
        function openModal(id) {
            const modal = document.getElementById(id);
            if (modal) modal.classList.add('active');
        }

        function closeModal(id) {
            const modal = document.getElementById(id);
            if (modal) modal.classList.remove('active');
        }

        // --- Logout Modal ---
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

        // --- Product Modals ---
        // Add Product
        document.querySelector('.add-btn')?.addEventListener('click', () => openModal('addProductModal'));

        // Edit Product
        document.querySelectorAll('.actions img[alt="Edit"]').forEach(btn =>
            btn.addEventListener('click', () => openModal('editProductModal'))
        );

        // Delete Product
        document.querySelectorAll('.actions img[alt="Delete"]').forEach(btn =>
            btn.addEventListener('click', () => openModal('deleteProductModal'))
        );

        // Close any modal on Cancel
        document.querySelectorAll('.cancel-btn').forEach(btn =>
            btn.addEventListener('click', () => {
                const modal = btn.closest('.product-overlay, .logout-modal');
                if (modal) modal.classList.remove('active');
            })
        );
    });
</script>

<#noparse>
<script>
function openModal(id) {
    document.getElementById(id)?.classList.add('active');
}
function closeModal(id) {
    document.getElementById(id)?.classList.remove('active');
}
document.addEventListener("DOMContentLoaded", () => {
    const tableBody = document.querySelector(".product-table tbody");
    const addModal = document.getElementById("addProductModal");
    const editModal = document.getElementById("editProductModal");
    const deleteModal = document.getElementById("deleteProductModal");

    let currentProductId = null;

    async function loadCategories() {
        try {
            const res = await fetch("/api/categories");
            const categories = await res.json();

            const addSelect = document.getElementById("addCategorySelect");
            const editSelect = document.getElementById("editCategorySelect");

            [addSelect, editSelect].forEach(select => {
                select.innerHTML = '<option value="">Select category</option>';
                categories.forEach(cat => {
                    const option = document.createElement("option");
                    option.value = cat.id;
                    option.textContent = cat.categoryName;
                    select.appendChild(option);
                });
            });
        } catch (err) {
            console.error("Error loading categories:", err);
        }
    }

    // --- Fetch all products ---
    async function loadProducts() {
        try {
            const res = await fetch("/api/products");
            const products = await res.json();
            tableBody.innerHTML = ""; // clear old rows
            products.forEach(p => {
                const row = document.createElement("tr");
                row.innerHTML = `
                    <td>${p.skuNumber}</td>
                    <td>${p.productName}</td>
                    <td>${p.category?.categoryName || "—"}</td>
                    <td>${p.inStock} items</td>
                    <td>${p.minimum}</td>
                    <td>${p.reorderQuantity}</td>
                    <td>₱${p.unitPrice.toFixed(2)}</td>
                    <td class="actions">
                        <img src="/images/edit_i.svg" alt="Edit" class="edit-btn" data-id="${p.id}">
                    </td>
                `;
                tableBody.appendChild(row);
            });
            attachActionEvents();
        } catch (err) {
            console.error("Error loading products:", err);
        }
    }

    // --- Attach Edit/Delete listeners dynamically ---
    function attachActionEvents() {
        document.querySelectorAll(".edit-btn").forEach(btn =>
            btn.addEventListener("click", async () => {
                currentProductId = btn.dataset.id;
                openModal('editProductModal');
                // Optionally: load the existing product data
                const res = await fetch(`/api/products/${currentProductId}`);
                const p = await res.json();
                const inputs = editModal.querySelectorAll("input");
                const select = editModal.querySelector("select");

                inputs[0].value = p.productName || "";
                inputs[1].value = p.skuNumber || "";
                select.value = p.category?.id || "";
                inputs[2].value = p.inStock ?? "";
                inputs[3].value = p.minimum ?? "";
                inputs[4].value = p.reorderQuantity ?? "";
                inputs[5].value = p.unitPrice ?? "";
            })
        );

        document.querySelectorAll(".delete-btn").forEach(btn =>
            btn.addEventListener("click", () => {
                currentProductId = btn.dataset.id;
                openModal('deleteProductModal');
            })
        );
    }

    // --- Add product ---
    addModal.querySelector(".confirm-btn").addEventListener("click", async () => {
        const inputs = addModal.querySelectorAll("input");
        const select = addModal.querySelector("select");

        const newProduct = {
            productName: inputs[0].value,
            skuNumber: inputs[1].value,
            category: { id: parseInt(select.value) },
            inStock: parseInt(inputs[2].value),
            minimum: parseInt(inputs[3].value),
            reorderQuantity: parseInt(inputs[4].value),
            unitPrice: parseFloat(inputs[5].value)
        };

        try {
            const res = await fetch("/api/products", {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(newProduct)
            });

            if (!res.ok) {
                console.error("Failed to add product:", await res.text());
                return;
            }

            // Clear inputs
            inputs.forEach(input => input.value = "");
            select.value = "";

            // Close modal
            closeModal('addProductModal');

            // Reload product list and wait for it
            await loadProducts();
        } catch (err) {
            console.error("Error adding product:", err);
        }
    });

    // --- Edit product ---
    editModal.querySelector(".confirm-btn").addEventListener("click", async () => {
        const inputs = editModal.querySelectorAll("input");
        const select = editModal.querySelector("select");

        const updated = {
            productName: inputs[0].value,
            skuNumber: inputs[1].value,
            category: { id: parseInt(select.value) },
            inStock: parseInt(inputs[2].value),
            minimum: parseInt(inputs[3].value),
            reorderQuantity: parseInt(inputs[4].value),
            unitPrice: parseFloat(inputs[5].value)
        };

        await fetch(`/api/products/${currentProductId}`, {
            method: "PUT",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(updated)
        });

        closeModal('editProductModal');
        loadProducts();
    });

    // --- Delete product ---
    deleteModal.querySelector(".delete-btn").addEventListener("click", async () => {
        try {
            const res = await fetch(`/api/products/${currentProductId}`, { method: "DELETE" });
            if (!res.ok) throw new Error("Failed to delete");
            closeModal('deleteProductModal');
            await loadProducts();
        } catch (err) {
            console.error("Error deleting product:", err);
            alert("❌ Could not delete product.");
        }
    });

    // --- Load on start ---
    loadProducts();
    loadCategories(); 
});
</script>
</#noparse>