<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KuraStock | Change Password</title>

    <!-- CSS -->
    <link rel="stylesheet" href="/css/change_pw.css">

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
            <div class="form-container">
                <h1>CHANGE<br>PASSWORD</h1>

                <#if error??><div class="error-box">${error}</div></#if>
                <#if success??><div class="success-box">${success}</div></#if>

                <form method="post" action="/change_pw" onsubmit="return validatePassword()">
                <input type="hidden" name="token" value="${token!}">
                <label for="new-password">New Password</label>
                <input type="password" id="new-password" name="newPassword" placeholder="Enter new password here" required>

                <label for="confirm-password">Confirm Password</label>
                <input type="password" id="confirm-password" placeholder="Confirm new password here" required>

                <button type="submit">CHANGE PASSWORD</button>
                </form>
            </div>
        </div>

    <div class="right-section">
      <img src="/images/hero_image_r.svg" alt="Change Password Illustration" class="hero-image">
    </div>
  </div>

  <script>
    function validatePassword() {
      const pw = document.getElementById('new-password').value;
      const cpw = document.getElementById('confirm-password').value;
      if (pw !== cpw) {
        alert('Passwords do not match');
        return false;
      }
      return true;
    }
  </script>
</body>

</html>