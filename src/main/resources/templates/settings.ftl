<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Settings</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/settings.css">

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
                    <a href="/reports"><img src="/images/reports_i.svg" alt="">Reports</a>
                    <a href="/settings" class="active"><img src="/images/settings_i.svg" alt="">Settings</a>
                </nav>
            </div>
            <a href="#" class="logout"><img src="/images/logout_i.svg" alt="">Log Out</a>
        </aside>

        <!-- Main Dashboard -->
        <main class="main">
            <header class="header">
                <div class="search-area">
                    <img src="/images/settings_i_circle.svg" class="home-icon" alt="">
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
                <h1>Settings</h1>
                <p>Configure your account and system preferences.</p>

                <div class="settings-cards">
                    <!-- Profile Card -->
                    <div class="settings-card">
                        <h2><img src="/images/profile_i.svg" alt=""> Profile</h2>
                        <form>
                            <input type="text" placeholder="Full Name">
                            <input type="email" placeholder="Email">
                            <input type="text" placeholder="Administrator" readonly>
                            <button type="button" class="save-btn">Save Changes</button>
                        </form>
                    </div>

                    <!-- Security Card -->
                    <div class="settings-card">
                        <h2><img src="/images/security_i.svg" alt=""> Security</h2>
                        <form>
                            <input type="password" placeholder="Current Password">
                            <input type="password" placeholder="New Password">
                            <input type="password" placeholder="Confirm Password">
                            <button type="button" class="update-btn">Update Password</button>
                        </form>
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
document.addEventListener("DOMContentLoaded", async () => {
    // === Fetch User Details ===
    try {
        const response = await fetch(`/api/settings`);
        if (!response.ok) throw new Error("Failed to load user details");
        const user = await response.json();

        document.querySelector('input[placeholder="Full Name"]').value = user.name || "";
        document.querySelector('input[placeholder="Email"]').value = user.email || "";
        document.querySelector('input[placeholder="Administrator"]').value = user.role || "Administrator";
    } catch (err) {
        console.error(err);
        alert("Error loading user information");
    }

    // === Save Profile Changes ===
    document.querySelector(".save-btn").addEventListener("click", async () => {
        const name = document.querySelector('input[placeholder="Full Name"]').value.trim();
        const email = document.querySelector('input[placeholder="Email"]').value.trim();

        if (!name || !email) {
            alert("Name and Email cannot be empty!");
            return;
        }

        try {
            const res = await fetch(`/api/settings/profile`, {
                method: "PUT",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ name, email })
            });

            alert(res.ok ? "Profile updated successfully!" : "Failed to update profile");
        } catch (err) {
            console.error(err);
            alert("Error updating profile");
        }
    });

    // === Update Password ===
    document.querySelector(".update-btn").addEventListener("click", async () => {
        const currentPassword = document.querySelector('input[placeholder="Current Password"]').value.trim();
        const newPassword = document.querySelector('input[placeholder="New Password"]').value.trim();
        const confirmPassword = document.querySelector('input[placeholder="Confirm Password"]').value.trim();

        if (!currentPassword || !newPassword || !confirmPassword) {
            alert("Please fill in all fields");
            return;
        }

        if (newPassword !== confirmPassword) {
            alert("New passwords do not match!");
            return;
        }

        try {
            const res = await fetch(`/api/settings/password`, {
                method: "PUT",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({ currentPassword, newPassword })
            });

            const message = await res.text();
            alert(message);
        } catch (err) {
            console.error(err);
            alert("Error updating password");
        }
    });
});
</script>