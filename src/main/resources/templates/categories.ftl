<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Categories</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/categories.css">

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
                    <a href="/categories" class="active"><img src="/images/categories_i.svg" alt="">Categories</a>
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
                    <img src="/images/categories_i_circle.svg" class="home-icon" alt="">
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
                <div class="categories-header">
                    <h1>Categories</h1>
                    <button class="add-btn">
                        <img src="/images/add_i.svg" alt="">
                    </button>
                </div>
                <p>Organize your products.</p>

                <div class="categories-card">
                    <div class="search-bar">
                        <input id="categorySearch" type="text" placeholder="Search categories..." aria-label="Search categories">
                        <img src="/images/search_i.svg" class="search-icon" alt="Search" id="categorySearchBtn">
                    </div>

                    <script>
                    document.addEventListener('DOMContentLoaded', () => {
                        const input = document.getElementById('categorySearch');
                        const btn = document.getElementById('categorySearchBtn');

                        const createNoResults = () => {
                            let el = document.querySelector('.categories-card .no-results');
                            if (!el) {
                                el = document.createElement('p');
                                el.className = 'no-results';
                                el.textContent = 'No categories found.';
                                // place it just above the grid (grid exists after this placeholder)
                                const grid = document.querySelector('.categories-grid');
                                if (grid && grid.parentNode) grid.parentNode.insertBefore(el, grid);
                                else document.querySelector('.categories-card')?.appendChild(el);
                            }
                            el.style.display = 'none';
                            return el;
                        };

                        const noResultsEl = createNoResults();

                        const filterCards = () => {
                            const q = input.value.trim().toLowerCase();
                            const cards = Array.from(document.querySelectorAll('.category-card'));
                            let anyVisible = false;
                            cards.forEach(card => {
                                const titleEl = card.querySelector('.category-header h3');
                                const name = (titleEl ? titleEl.textContent : '').trim().toLowerCase();
                                const match = q === '' || name.indexOf(q) !== -1;
                                card.style.display = match ? '' : 'none';
                                if (match) anyVisible = true;
                            });
                            noResultsEl.style.display = anyVisible ? 'none' : '';
                        };

                        // simple debounce
                        const debounce = (fn, ms = 200) => {
                            let t;
                            return (...args) => { clearTimeout(t); t = setTimeout(() => fn(...args), ms); };
                        };

                        input.addEventListener('input', debounce(filterCards, 150));
                        btn.addEventListener('click', filterCards);
                        input.addEventListener('keydown', (e) => {
                            if (e.key === 'Escape') { input.value = ''; filterCards(); }
                            if (e.key === 'Enter') { e.preventDefault(); filterCards(); }
                        });

                        // ensure filter runs after any async updates (product count script)
                        setTimeout(filterCards, 250);
                    });
                    </script>

                    <div class="categories-grid">
                    <#list categories as category>
                        <div class="category-card">
                        <div class="category-header">
                            <img src="/images/categories_i.svg" alt="">
                            <h3>${category.categoryName}</h3>
                        </div>
                        <br>
                        <hr>
                        <br>
                        <p>Products: <span>0</span></p>
                        <div class="category-actions">
                            <button type="button" onclick="openEditModal(${category.id}, '${category.categoryName}')">
                            <img src="/images/edit_i_2.svg" alt="Edit">
                            </button>
                        </div>
                        </div>
                    </#list>

                    <#if categories?size == 0>
                        <p>No categories found.</p>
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

<!-- ADD CATEGORY MODAL -->
<div class="purchase-overlay" id="addCategoryModal">
    <div class="purchase-box">
        <img src="/images/add_category_i.svg" alt="Add" class="modal-icon">
        <h2>Add Category</h2>
        <form action="/categories/add" method="post">
            <input type="text" name="categoryName" placeholder="Enter category name here" required>
            <div class="purchase-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="confirm-btn">Add</button>
            </div>
        </form>
    </div>
</div>

<!-- EDIT CATEGORY MODAL -->
<div class="purchase-overlay" id="editCategoryModal">
    <div class="purchase-box">
        <img src="/images/add_category_i.svg" alt="Edit" class="modal-icon">
        <h2>Edit Category</h2>
        <form action="/categories/edit" method="post">
            <input type="hidden" id="editCategoryId" name="id">
            <input type="text" id="editCategoryName" name="categoryName" placeholder="Enter new category name here" required>
            <div class="purchase-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="confirm-btn">Save</button>
            </div>
        </form>
    </div>
</div>

<!-- DELETE CATEGORY MODAL -->
<div class="purchase-overlay" id="deleteCategoryModal">
    <div class="purchase-box">
        <div class="logout-icon">!</div>
        <h2>Delete Category?</h2>
        <form action="/categories/delete" method="post">
            <input type="hidden" id="deleteCategoryId" name="id">
            <div class="purchase-buttons">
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

    // ===== Category Modals =====
    const addCategoryBtn = document.querySelector(".add-btn");
    const addCategoryModal = document.getElementById("addCategoryModal");
    const editCategoryModal = document.getElementById("editCategoryModal");
    const deleteCategoryModal = document.getElementById("deleteCategoryModal");

    // Add Category Modal
    if (addCategoryBtn && addCategoryModal) {
        addCategoryBtn.addEventListener("click", () => openModal(addCategoryModal));
    }

    // ===== Global functions for edit/delete =====
    window.openEditModal = function (id, name) {
        document.getElementById("editCategoryId").value = id;
        document.getElementById("editCategoryName").value = name;
        openModal(editCategoryModal);
    };

    window.openDeleteModal = function (id) {
        document.getElementById("deleteCategoryId").value = id;
        openModal(deleteCategoryModal);
    };

    // ===== Close Buttons (shared for all modals) =====
    const cancelButtons = document.querySelectorAll(".cancel-btn");
    cancelButtons.forEach(btn => {
        btn.addEventListener("click", () => {
            document.querySelectorAll(".purchase-overlay, .logout-overlay")
                .forEach(overlay => closeModal(overlay));
        });
    });

    // ===== Click Outside to Close =====
    document.querySelectorAll(".purchase-overlay, .logout-overlay").forEach(overlay => {
        overlay.addEventListener("click", (e) => {
            if (e.target === overlay) closeModal(overlay);
        });
    });
});
</script>

<script>
document.addEventListener("DOMContentLoaded", async () => {
    try {
        const [categoriesRes, productsRes] = await Promise.all([
            fetch("/api/categories"),
            fetch("/api/products")
        ]);

        const categories = await categoriesRes.json();
        const products = await productsRes.json();

        // Count how many products per category
        const counts = {};
        products.forEach(p => {
            if (p.category?.id) {
                counts[p.category.id] = (counts[p.category.id] || 0) + 1;
            }
        });

        // Update the DOM
        document.querySelectorAll(".category-card").forEach(card => {
            const id = card.querySelector("button").getAttribute("onclick").match(/\d+/)[0];
            const count = counts[id] || 0;
            card.querySelector("p span").textContent = count;
        });

    } catch (err) {
        console.error("Error counting products:", err);
    }
});
</script>