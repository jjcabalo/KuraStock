<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Dashboard</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/dashboard.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Ultra&display=swap"
        rel="stylesheet">

    <!-- Favicon -->
    <link rel="icon" type="image/svg+xml" href="/images/logo_h_i.svg">

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
                    <a href="/dashboard" class="active"><img src="/images/dashboard_i.svg" alt="">Dashboard</a>
                    <a href="/products"><img src="/images/products_i.svg" alt="">Products</a>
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
                    <img src="/images/dashboard_i_circle.svg" class="home-icon" alt="">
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
                <h1>Dashboard</h1>
                <p>Overview of KuraStock System.</p>

<div class="cards">
    <div class="card peach">
        <img src="/images/total_products_i.svg" alt="">
        <h2>${totalProducts}</h2>
        <h3>Total Products</h3>
        <p>Total count of products</p>
    </div>
    <div class="card pink">
        <img src="/images/stock_in_i_y.svg" alt="">
        <h2>${totalInStockItems}</h2>
        <h3>Total In Stock Items</h3>
        <p>Count of In-Stock Items</p>
    </div>
    <div class="card green">
        <img src="/images/total_inventory_value_i.svg" alt="">
        <h2>₱${totalInventoryValue?string["#,##0.00"]}</h2>
        <h3>Total Inventory Value</h3>
        <p>Inventory price summation</p>
    </div>
    <div class="card purple">
        <img src="/images/number_of_orders_today_i.svg" alt="">
        <h2>${totalOrders}</h2>
        <h3>Number of Sales Made</h3>
        <p>Displaying total number of sales made...</p>
    </div>
</div>

                <div class="lower-grid">
                    <div class="left-column">
                        <div class="box top-products">
                            <h3>Top Products by Category</h3>
                            <canvas id="barChart"></canvas>
                        </div>

                        <div class="box top-suppliers">
                            <h3>Top Suppliers</h3>
                            <canvas id="pieChart" class="pie-chart"></canvas>
                        </div>
                    </div>

                    <div class="box low-stock">
                        <h3>About KuraStock</h3>
                        <p style="margin-top: 20px; text-align: justify;">KuraStock is an inventory management system designed to help businesses efficiently track and manage their stock levels, suppliers, and purchase orders. With KuraStock, users can easily monitor low stock items, generate purchase orders, and analyze sales data to make informed decisions.</p>
                        <div style="display:flex;justify-content:center;align-items:center; margin-left: -30px; margin-top: -20px;">
                            <img src="/images/hero_image.svg" alt="KuraStock Logo" class="kurastock-logo" style="max-width:90%;height:auto;display:block;">
                        </div>
                        <!--
                        <div class="alerts-list">
                            <div class="alert">
                                <img src="/images/alert_i.svg" alt="">
                                <div class="details">
                                    <strong>Product Name (SKU-0000)</strong>
                                    <p>Current Stock: 8 | Minimum Stock: 21 | Reorder Quantity: 145</p>
                                </div>
                                <button><img src="/images/purchase_order_i.svg" alt=""></button>
                            </div>
                            <div class="alert">
                                <img src="/images/alert_i.svg" alt="">
                                <div class="details">
                                    <strong>Product Name (SKU-0001)</strong>
                                    <p>Current Stock: 8 | Minimum Stock: 45 | Reorder Quantity: 150</p>
                                </div>
                                <button><img src="/images/purchase_order_i.svg" alt=""></button>
                            </div>
                        </div>
                        -->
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

<!-- Add Purchase Order Modal -->
<div class="purchase-overlay" id="purchaseModal">
    <div class="purchase-box">
        <div class="purchase-icon">!</div>
        <h2>Add Purchase Order</h2>
        <p>Generate a purchase order to restock items from suppliers.</p>

        <form class="purchase-form">
            <input type="text" placeholder="Select supplier here">
            <input type="date" placeholder="Select order date here">
            <div class="item-input">
                <input type="text" placeholder="Select items here">
                <input type="text" placeholder="Quantity">
                <button type="button" class="add-item-btn">+</button>
            </div>
            <div class="item-list">Sinigang Mix [5] - ₱ 2234.31</div>
            <div class="amount-field">
                <input type="text" placeholder="Total Amount" readonly>
            </div>
            <div class="purchase-buttons">
                <button type="button" class="cancel-btn">Cancel</button>
                <button type="submit" class="add-btn">Add</button>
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
    function closeLogoutModal() {
        document.getElementById('logoutModal').classList.remove('active');
    }

    document.addEventListener("DOMContentLoaded", () => {
        const logoutLink = document.querySelector('.logout');
        const logoutModal = document.getElementById('logoutModal');
        const cancelBtn = logoutModal?.querySelector('.cancel-btn');

        if (logoutLink && logoutModal && cancelBtn) {
            // Show modal
            logoutLink.addEventListener('click', (e) => {
                e.preventDefault();
                logoutModal.classList.add('active');
            });

            // Close when pressing cancel
            cancelBtn.addEventListener('click', closeLogoutModal);

            // Close when clicking outside modal box
            logoutModal.addEventListener('click', (e) => {
                if (e.target === logoutModal) closeLogoutModal();
            });
        }

        // --- Purchase Modal Logic ---
        const purchaseButtons = document.querySelectorAll('.alert button');
        const purchaseModal = document.getElementById('purchaseModal');
        const purchaseCancelBtn = purchaseModal?.querySelector('.cancel-btn');

        if (purchaseButtons.length && purchaseModal && purchaseCancelBtn) {
            purchaseButtons.forEach(btn => {
                btn.addEventListener('click', (e) => {
                    e.preventDefault();
                    purchaseModal.classList.add('active');
                });
            });

            purchaseCancelBtn.addEventListener('click', () => {
                purchaseModal.classList.remove('active');
            });

            purchaseModal.addEventListener('click', (e) => {
                if (e.target === purchaseModal) {
                    purchaseModal.classList.remove('active');
                }
            });
        }
    });
</script>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const logoutLink = document.querySelector('.logout');
    const logoutModal = document.getElementById('logoutModal');
    const cancelLogoutBtn = document.getElementById('cancelLogoutBtn');

    if (logoutLink && logoutModal && cancelLogoutBtn) {
        // Open modal
        logoutLink.addEventListener('click', (e) => {
            e.preventDefault();
            logoutModal.classList.add('active');
        });

        // Close modal via Cancel button
        cancelLogoutBtn.addEventListener('click', () => {
            logoutModal.classList.remove('active');
        });

        // Close when clicking outside
        logoutModal.addEventListener('click', (e) => {
            if (e.target === logoutModal) {
                logoutModal.classList.remove('active');
            }
        });
    }
});
</script>


<script>
    const categories = [<#list categories as c>"${c}"<#if c_has_next>,</#if></#list>];
    const productCounts = [<#list productCounts as p>${p}<#if p_has_next>,</#if></#list>];

    const supplierNames = [<#list supplierNames as s>"${s}"<#if s_has_next>,</#if></#list>];
    const supplierTotals = [<#list supplierTotals as t>${t}<#if t_has_next>,</#if></#list>];

    const barCtx = document.getElementById('barChart').getContext('2d');
    new Chart(barCtx, {
        type: 'bar',
        data: {
            labels: categories,
            datasets: [{
                label: 'Total Products Sold',
                data: productCounts,
                backgroundColor: '#7994C4',
                borderColor: '#000',
                borderWidth: 2,
                borderRadius: 5
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { display: false } },
            scales: {
                x: { grid: { display: false }, ticks: { color: '#003b15' } },
                y: { beginAtZero: true, ticks: { color: '#003b15' } }
            }
        }
    });

    const pieCtx = document.getElementById('pieChart').getContext('2d');
    new Chart(pieCtx, {
        type: 'pie',
        data: {
            labels: supplierNames,
            datasets: [{
                data: supplierTotals,
                backgroundColor: ['#f9dce1', '#fce8c9', '#c9f2d5', '#e5d9fa'],
                borderColor: '#000',
                borderWidth: 2
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { color: '#003b15', font: { size: 13 } }
                }
            }
        }
    });
</script>