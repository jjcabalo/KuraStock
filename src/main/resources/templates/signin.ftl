<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Sign In</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/signin.css">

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
                <h1>SIGN IN</h1>
                <p class="subtitle">Please log in to access the <strong>admin</strong> account.</p>
                <#if error??>
                    <div class="error-box">
                        ${error}
                    </div>
                </#if>
                <form method="post" action="/signin">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="Enter email address here" required>

                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter password here" required>

                    <div class="forgot">
                        <a href="/forgot_pw">Forgot Password?</a>
                    </div>

                    <button type="submit">LOGIN</button>
                </form>
            </div>
        </div>

    </div>
</body>

</html>