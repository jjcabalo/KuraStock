<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Suppliers</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/suppliers.css">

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
                    <a href="/suppliers" class="active"><img src="/images/suppliers_i.svg" alt="">Suppliers</a>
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
                    <img src="/images/suppliers_i_circle.svg" class="home-icon" alt="">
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
                <div class="suppliers-header">
                    <h1>Suppliers</h1>
                    <button class="add-btn">
                        <img src="/images/add_i.svg" alt="Add Supplier">
                    </button>
                </div>
                <p>Manage your suppliers.</p>

                <div class="suppliers-card">
                    <div class="search-bar">
                        <input type="text" id="supplierSearch" placeholder="Search suppliers..." aria-label="Search suppliers">
                        <img src="/images/search_i.svg" class="search-icon" alt="Search">
                    </div>

                    <script>
                    (function () {
                        const input = document.getElementById('supplierSearch');
                        if (!input) return;

                        const getCardText = (card) => {
                            const name = card.querySelector('h3')?.textContent || '';
                            const info = Array.from(card.querySelectorAll('.supplier-info div')).map(d => d.textContent || '').join(' ');
                            const status = card.querySelector('.status')?.textContent || '';
                            return (name + ' ' + info + ' ' + status).toLowerCase();
                        };

                        input.addEventListener('input', () => {
                            const q = input.value.trim().toLowerCase();
                            const cards = document.querySelectorAll('.supplier-grid .supplier-card');
                            cards.forEach(card => {
                                const text = getCardText(card);
                                card.style.display = (q === '' || text.includes(q)) ? '' : 'none';
                            });
                        });

                        // optional: clear search on navigation back (pageshow handled elsewhere)
                    })();
                    </script>

                    <div class="supplier-grid">
                        <#if suppliers?? && (suppliers?size > 0)>
                            <#list suppliers as supplier>
                                <div class="supplier-card" data-id="${supplier.id?default('')}">
                                    <div class="supplier-header">
                                        <div class="supplier-name">
                                            <img src="/images/suppliers_i.svg" alt="">
                                            <h3>${supplier.companyName}</h3>
                                        </div>
                                        <span class="status ${supplier.status?lower_case}">${supplier.status}</span>
                                    </div>

                                    <div class="supplier-info">
                                        <div><img src="/images/phone_i.svg" alt="">${supplier.contactNumber}</div>
                                        <div><img src="/images/email_i.svg" alt="">${supplier.email}</div>
                                        <div><img src="/images/loc_i.svg" alt="">${supplier.address}</div>
                                        <div><img src="/images/payment_i.svg" alt="">${supplier.paymentOption}</div>
                                    </div>
                                    <br><hr><br>
                                    <div class="supplier-footer">
                                        <span>Click <strong>to edit ${supplier.companyName}</strong></span>
                                        <div class="actions">
                                            <button data-id="${supplier.id?default('')}" class="edit-btn">
                                                <img src="/images/edit_i_2.svg" alt="Edit">
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </#list>
                        <#else>
                            <p style="text-align:center;">No suppliers available.</p>
                        </#if>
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

<!-- Add Supplier Modal -->
<div class="supplier-overlay" id="addSupplierModal">
    <div class="supplier-box">
        <div class="logout-icon">!</div>
        <h2>Add Supplier</h2>
        <p>Enter supplier information to easily manage your product sources.</p>

        <form id="addSupplierForm" class="supplier-form">
            <input type="text" name="companyName" placeholder="Enter supplier name here" required>
            <input type="email" name="email" placeholder="Enter supplier email here" required>
            <input type="text" name="contactNumber" placeholder="Enter supplier phone here" required>
            <input type="text" name="address" placeholder="Enter supplier complete address here" required>
            <select name="paymentOption" required>
                <option disabled selected>Select payment option</option>
                <option value="Cash">Cash</option>
                <option value="Credit">Credit</option>
            </select>
            <select name="status" required>
                <option disabled selected>Select supplier status here</option>
                <option value="Active">Active</option>
                <option value="Inactive">Inactive</option>
            </select>
            <div class="supplier-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="confirm-btn">Confirm</button>
            </div>
        </form>
    </div>
</div>

<!-- Edit Supplier Modal -->
<div class="supplier-overlay" id="editSupplierModal">
    <div class="supplier-box">
        <div class="logout-icon">!</div>
        <h2>Edit Supplier</h2>
        <p>Modify supplier details to keep your records up to date.</p>

        <form class="supplier-form" id="editSupplierForm">
            <input type="hidden" name="id" id="editSupplierId">
            <input type="text" name="companyName" id="editCompanyName" placeholder="Enter supplier name here" required>
            <input type="email" name="email" id="editEmail" placeholder="Enter supplier email here" required>
            <input type="text" name="contactNumber" id="editContactNumber" placeholder="Enter supplier phone here" required>
            <input type="text" name="address" id="editAddress" placeholder="Enter supplier complete address here" required>
            <select name="paymentOption" id="editPaymentOption" required>
                <option disabled selected>Select payment option</option>
                <option value="Cash">Cash</option>
                <option value="Credit">Credit</option>
            </select>
            <select name="status" id="editStatus" required>
                <option disabled selected>Select supplier status here</option>
                <option value="Active">Active</option>
                <option value="Inactive">Inactive</option>
            </select>
            <div class="supplier-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="save-btn">Save</button>
            </div>
        </form>
    </div>
</div>

<!-- Delete Supplier Modal 
<div class="supplier-overlay" id="deleteSupplierModal">
    <div class="supplier-box small">
        <div class="logout-icon">!</div>
        <h2>Delete Supplier?</h2>
        <form id="deleteSupplierForm">
            <input type="hidden" name="id" id="deleteSupplierId">
            <div class="supplier-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="delete-btn">Delete</button>
            </div>
        </form>
    </div>
</div>
-->

</html>

<script>
window.addEventListener("pageshow", function (event) {
    if (event.persisted) {
        window.location.reload();
    }
});
</script>

<#noparse>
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
            logoutModal.addEventListener("click", (e) => {
                if (e.target === logoutModal) closeModal(logoutModal);
            });
        }

        // ===== Supplier Modals =====
        const addBtn = document.querySelector(".suppliers-header .add-btn");
        const editBtns = document.querySelectorAll(".actions button:first-child");
        const deleteBtns = document.querySelectorAll(".actions button:last-child");

        const addModal = document.getElementById("addSupplierModal");
        const editModal = document.getElementById("editSupplierModal");
        const deleteModal = document.getElementById("deleteSupplierModal");

        // --- Add Supplier ---
        if (addBtn && addModal) {
            addBtn.addEventListener("click", () => openModal(addModal));
            addModal.querySelector(".cancel-btn")?.addEventListener("click", () => closeModal(addModal));
            addModal.addEventListener("click", (e) => { if (e.target === addModal) closeModal(addModal); });
        }

        // --- Edit Supplier ---
        if (editBtns.length && editModal) {
            editBtns.forEach(btn => {
                btn.addEventListener("click", (e) => {
                    const card = e.target.closest(".supplier-card");
                    const id = card.dataset.id;
                    const name = card.querySelector("h3").textContent.trim();
                    const email = card.querySelector(".supplier-info div:nth-child(2)").textContent.trim();
                    const contact = card.querySelector(".supplier-info div:nth-child(1)").textContent.trim();
                    const address = card.querySelector(".supplier-info div:nth-child(3)").textContent.trim();
                    const payment = card.querySelector(".supplier-info div:nth-child(4)").textContent.trim();
                    const status = card.querySelector(".status").textContent.trim();

                    document.getElementById("editSupplierId").value = id;
                    document.getElementById("editCompanyName").value = name;
                    document.getElementById("editEmail").value = email;
                    document.getElementById("editContactNumber").value = contact;
                    document.getElementById("editAddress").value = address;
                    document.getElementById("editPaymentOption").value = payment;
                    document.getElementById("editStatus").value = status;

                    openModal(editModal);
                });
            });

            editModal.querySelector(".cancel-btn")?.addEventListener("click", () => closeModal(editModal));
            editModal.addEventListener("click", (e) => { if (e.target === editModal) closeModal(editModal); });
        }

        // --- Delete Supplier ---
        if (deleteBtns.length && deleteModal) {
            deleteBtns.forEach(btn => {
                btn.addEventListener("click", (e) => {
                    const card = e.target.closest(".supplier-card");
                    const id = card.dataset.id;
                    document.getElementById("deleteSupplierId").value = id;
                    openModal(deleteModal);
                });
            });

            deleteModal.querySelector(".cancel-btn")?.addEventListener("click", () => closeModal(deleteModal));
            deleteModal.addEventListener("click", (e) => { if (e.target === deleteModal) closeModal(deleteModal); });
        }
    });

    // --- Handle Add Supplier Form ---
    const addSupplierForm = document.getElementById("addSupplierForm");
    if (addSupplierForm) {
        addSupplierForm.addEventListener("submit", async (e) => {
            e.preventDefault(); // stop normal form post

            const formData = new FormData(addSupplierForm);
            const supplier = Object.fromEntries(formData.entries());

            try {
                const response = await fetch("/api/suppliers", {
                    method: "POST",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify(supplier)
                });

                if (response.ok) {
                    location.reload(); // refresh list or manually update UI
                } else {
                    alert("❌ Failed to add supplier. Check server logs.");
                }
            } catch (err) {
                console.error(err);
                alert("⚠️ Error connecting to server.");
            }
        });
    }

    // --- Handle Edit Supplier Form ---
    const editSupplierForm = document.getElementById("editSupplierForm");
    if (editSupplierForm) {
        editSupplierForm.addEventListener("submit", async (e) => {
            e.preventDefault();

            const formData = new FormData(editSupplierForm);
            const supplier = Object.fromEntries(formData.entries());
            const id = supplier.id;

            try {
                const response = await fetch(`/api/suppliers/${id}`, {
                    method: "PUT",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify(supplier)
                });

                if (response.ok) {
                    location.reload();
                } else {
                    alert("❌ Failed to update supplier. Check server logs.");
                }
            } catch (err) {
                console.error(err);
                alert("⚠️ Error connecting to server.");
            }
        });
    }

    // --- Handle Delete Supplier Form ---
    const deleteSupplierForm = document.getElementById("deleteSupplierForm");
    if (deleteSupplierForm) {
        deleteSupplierForm.addEventListener("submit", async (e) => {
            e.preventDefault();

            const formData = new FormData(deleteSupplierForm);
            const id = formData.get("id");

            try {
                const response = await fetch(`/api/suppliers/${id}`, {
                    method: "DELETE"
                });

                if (response.ok) {
                    location.reload();
                } else {
                    alert("❌ Failed to delete supplier. Check server logs.");
                }
            } catch (err) {
                console.error(err);
                alert("⚠️ Error connecting to server.");
            }
        });
    }
</script>
</#noparse>