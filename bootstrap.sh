#!/bin/bash

# Оновлення системи та встановлення Apache
apt-get update -y
apt-get install apache2 -y

# Зміна стандартного порту
sed -i "s/Listen 80/Listen ${port}/g" /etc/apache2/ports.conf

# Створення DocumentRoot
mkdir -p ${doc_root}
echo "<html><body><h1>Welcome to Lab 3 - Variant 19!</h1><p>Running on port ${port}</p></body></html>" > ${doc_root}/index.html

# Налаштування прав доступу
chown -R www-data:www-data ${doc_root}
chmod -R 755 ${doc_root}

# Створення віртуального хоста та налаштування прав доступу
cat <<EOF > /etc/apache2/sites-available/site_19.conf
<VirtualHost *:${port}>
    ServerName ${server_name}
    DocumentRoot ${doc_root}

    <Directory ${doc_root}>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
EOF

# Активація нового сайту та деактивація дефолтного
a2ensite site_19.conf
a2dissite 000-default.conf

# Перезапуск служби Apache
systemctl restart apache2