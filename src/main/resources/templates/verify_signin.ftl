<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Sign In</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/verify_signin.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Ultra&display=swap"
        rel="stylesheet">

    <!-- Favicon -->
    <link rel="icon" type="image/svg+xml" href="/images/logo_h_i.svg">
</head>

<body>
    <div class="container">

        <!-- Left Section -->
        <div class="left-section">
            <img src="/images/logo.svg" alt="KuraStock Logo" class="logo">
            <div class="hero">
                <img src="/images/hero_image.svg" alt="Admin Illustration">
            </div>
            <div class="welcome-text">
                <h2>WELCOME!</h2>
                <p>KuraStock is a Japanese inspired inventory system helping you take full control of your inventory.
                </p>
            </div>
        </div>

        <!-- Right Section -->
        <div class="right-section">
            <div class="form-container">
                <h1>VERIFY LOGIN</h1>
                <p class="subtitle">Please check admin email to see your OTP code.</p>
                <#if error??>
                    <div class="error-box">
                        ${error}
                    </div>
                </#if>
                <form method="post" action="/verify">
                        <input type="text" id="otp" name="otp" placeholder="Enter OTP code here" required>
                        <button type="submit">VERIFY</button>
                </form>
            </div>
        </div>

    </div>
</body>

</html>