<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Reports</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/reports.css">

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
                    <a href="/purchase"><img src="/images/purchase_i.svg" alt="">Purchase</a>
                    <a href="/reports" class="active"><img src="/images/reports_i.svg" alt="">Reports</a>
                    <a href="/settings"><img src="/images/settings_i.svg" alt="">Settings</a>
                </nav>
            </div>
            <a href="#" class="logout"><img src="/images/logout_i.svg" alt="">Log Out</a>
        </aside>

        <!-- Main Dashboard -->
        <main class="main">
            <header class="header">
                <div class="search-area">
                    <img src="/images/reports_i_circle.svg" class="home-icon" alt="">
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
                <h1>Downloadable Reports</h1>
                <p>Generate and view inventory system reports.</p>
                <div class="cards">
                    <div class="card peach">
                        <img src="/images/dl_orange_i.svg" alt="">
                        <h2>PDF</h2>
                        <h3>Inventory Summary</h3>
                        <p>Click card to generate report</p>
                    </div>
                    <div class="card pink">
                        <img src="/images/dl_pink_i.svg" alt="">
                        <h2>PDF</h2>
                        <h3>List of Suppliers</h3>
                        <p>Click card to generate report</p>
                    </div>
                    <div class="card peach">
                        <img src="/images/dl_orange_i.svg" alt="">
                        <h2>PDF</h2>
                        <h3>Purchase Report</h3>
                        <p>Click card to generate report</p>
                    </div>
                    <div class="card pink">
                        <img src="/images/dl_pink_i.svg" alt="">
                        <h2>PDF</h2>
                        <h3>List of Categories</h3>
                        <p>Click card to generate report</p>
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

</html>

<script>
window.addEventListener("pageshow", function (event) {
    if (event.persisted) {
        window.location.reload();
    }
});
</script>

<script>
    const logoutBtn = document.querySelector('.logout');
    const modal = document.getElementById('logoutModal');
    const cancelBtn = document.querySelector('.cancel-btn');

    logoutBtn.addEventListener('click', (e) => {
        e.preventDefault();
        modal.classList.add('active');
    });

    cancelBtn.addEventListener('click', () => {
        modal.classList.remove('active');
    });
</script>

<script>
document.addEventListener("DOMContentLoaded", () => {
  const cards = document.querySelectorAll(".cards .card");
  const endpoints = [
    "/api/reports/inventory-summary",
    "/api/reports/suppliers",
    "/api/reports/purchases",
    "/api/reports/categories"
  ];

  cards.forEach((card, i) => {
    card.addEventListener("click", () => {
      const url = endpoints[i];
      if (!url) return alert("Report not yet available!");
      window.open(url, "_blank");
    });
  });
});
</script>