#!/bin/bash
# Amazon Linux 2023 - installs nginx and serves the same page as S3.
# Paste this into EC2 -> Advanced details -> User data.
dnf install -y nginx
cat > /usr/share/nginx/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sunny Corner Café</title>
  <style>
    body { font-family: Georgia, serif; margin: 0; background: #fdf8f2; color: #3b2f2f; }
    header { background: #6f4e37; color: #fff; text-align: center; padding: 48px 16px; }
    header h1 { margin: 0 0 8px; font-size: 2.4rem; }
    main { max-width: 760px; margin: 0 auto; padding: 32px 16px; }
    h2 { border-bottom: 2px solid #d9c3a5; padding-bottom: 6px; }
    .menu { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 16px; }
    .item { background: #fff; border: 1px solid #eadbc8; border-radius: 10px; padding: 16px; }
    .item b { display: block; margin-bottom: 4px; }
    .price { color: #a0522d; font-weight: bold; }
    footer { text-align: center; padding: 24px; font-size: .9rem; color: #7a6a5a; }
  </style>
</head>
<body>
  <header>
    <h1>Sunny Corner Café</h1>
    <p>Fresh coffee, homemade cakes, good company.</p>
  </header>
  <main>
    <h2>About Us</h2>
    <p>We are a small neighborhood café serving hand-roasted coffee and pastries baked every morning. Come in, grab a seat by the window and relax.</p>

    <h2>Menu</h2>
    <div class="menu">
      <div class="item"><b>Espresso</b>Rich and bold. <span class="price">$2.50</span></div>
      <div class="item"><b>Cappuccino</b>Espresso with steamed milk foam. <span class="price">$3.50</span></div>
      <div class="item"><b>Cheesecake</b>Classic New York style. <span class="price">$4.00</span></div>
      <div class="item"><b>Croissant</b>Buttery and flaky. <span class="price">$2.00</span></div>
    </div>

    <h2>Opening Hours</h2>
    <p>Monday – Friday: 07:30 – 19:00<br>Saturday – Sunday: 09:00 – 18:00</p>
  </main>
  <footer>&copy; 2026 Sunny Corner Café</footer>
</body>
</html>
EOF
systemctl enable --now nginx
