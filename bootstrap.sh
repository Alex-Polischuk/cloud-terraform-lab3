#!/bin/bash
# Оновлення та встановлення Apache
apt-get update
apt-get install -y apache2

# Створення кастомного DocumentRoot
mkdir -p ${doc_root}
chown -R www-data:www-data ${doc_root}

# Створення сторінки index.html
cat <<EOF > ${doc_root}/index.html
<html>
<head><title>Lab 3 - Var 12</title></head>
<body>
<h1>Hello from Terraform!</h1>
<p>Student: Polishchuk Oleksandr</p>
<p>Server Name: ${server_name}</p>
<p>Port: ${web_port}</p>
</body>
</html>
EOF

# Налаштування кастомного порту в ports.conf
sed -i "s/Listen 80/Listen ${web_port}/" /etc/apache2/ports.conf

# Налаштування VirtualHost
cat <<EOF > /etc/apache2/sites-available/000-default.conf
<VirtualHost *:${web_port}>
    ServerName ${server_name}
    DocumentRoot ${doc_root}
    <Directory ${doc_root}>
        AllowOverride None
        Require all granted
    </Directory>
</VirtualHost>
EOF

# Дозволяємо глобальний доступ (запобігання 403 помилці)
echo "ServerName ${server_name}" >> /etc/apache2/apache2.conf

# Перезапуск Apache
systemctl restart apache2