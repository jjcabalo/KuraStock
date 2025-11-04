<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Password Link Sent</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/forgot_pw.css">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&family=Ultra&display=swap"
        rel="stylesheet">

    <!-- Favicon -->
    <link rel="icon" type="image/svg+xml" href="/images/logo_h_i.svg">
</head>

<body>
    <div class="container">

        <!-- LEFT SECTION -->
        <div class="left-section">
            <img src="images/hero_image_l.svg" alt="Admin Illustration" class="hero-image">
        </div>

        <!-- RIGHT SECTION -->
        <div class="right-section">
        <div class="form-container">
            <h1>PASSWORD<br>LINK SENT!</h1>
            <#if error??>
            <div class="error-box">${error}</div>
            <#else>
            <p class="subtitle">A password reset link has been sent to the admin email. Check your inbox.</p>
            </#if>

            <form action="/signin" method="get">
            <button type="submit">GO TO LOGIN</button>
            </form>
        </div>
        </div>

    </div>
</body>

</html>