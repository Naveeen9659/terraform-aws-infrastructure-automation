#!/bin/bash
set -eux

apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Project 03 - AWS Terraform Automation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            text-align: center;
            padding: 70px 20px;
        }
        .container {
            max-width: 700px;
            margin: auto;
            padding: 40px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        h1 { color: #232f3e; }
        p { color: #444; line-height: 1.7; }
        .status {
            color: #16803c;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>AWS Infrastructure Automation</h1>
        <p>Project 03 - Terraform and GitHub Actions</p>
        <p class="status">Application deployed successfully!</p>
        <p>Infrastructure provisioned using Terraform on AWS.</p>
    </div>
</body>
</html>
EOF