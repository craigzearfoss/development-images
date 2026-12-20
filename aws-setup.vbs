Create a VPC
	https://www.youtube.com/watch?v=ApGz8tpNLgo&t=13s
1. Go into VPC
2. Select Your VPCs on the left
3. Select Create VPC button
4. Select VPC and more
5. Name: cdz  ("-vpc" will automatically be appended to the name)
6. IPv4 CIDR block - change the first number instead of just using the default because everyone uses the default. Like
	15.0.0.0/20
7. Select a availability zones - 2
	And select to zone from the dropdowns.
8. Leave number of public subnets and Number of private subnets both at 2.
9. Select a VPC
10. Select all availability zone
11. Select default security group
12. Select a target group. If you need to create one:
		Select Instance
		Name: craigzearfoss-route53-tg
		Keep the rest of the defaults and click Next

----------------------------------------------------------------------------------------------------
Set up VPC to point domains to AWS
	https://www.youtube.com/watch?v=uf785CkJ4UE&t=12s
1. Go to Route %3 select Create Hosted Zone and copy the NS servers to GoDaddy
2. Create load balancer
     EC2 and on the left menu select Load Balancers and then Create Application Load Balance
		a. name: craigzearfoss-route53
		b. Internet-facing
		c. IPv4
		d. Select Create Target Group
3. Keep the rest of the defaults and click on Create load balancer
4. Select the Security tab above the bottom page section and click on the security group
5. If there aren't any rule click on the Edit inbound rules button and then click on Add rule button.
		Type: HTTP
		Port: 80
		Source: Anywhere-IPv4
		Click on Save rules.
6. Click on the load balancer and copy the DNS name and past it into you brower to test.
	You might need to edit the rule to get it to display the page.
		a. Click on the rule
		b. Select Return fixed response
		c. Change Response code to 200
		d. Put your response in the Respone body , something like "Coming soon..."
7. Go back to Route53 and select the Hostd zone amd click on the one you just created.
8. Click on the Create record button
	a. Keep Record type as A
	b. toggle the alias button
	c. For Route traffic to select Alias to Application and Classic Load Balancer
	d. Select the region
	e. Select the load balancer you created
	f. Click on Create Records which creates the A record. May take a little while to propagate

-----------------------------------------------------------------------------------------
Create EC2 instance
1. Select Ubuntu
2. Select instance type - t2.micro is the cheapest
3. Select a key pair. You might have to create on
4. Edit Network settings
	Change Auto-assign public IP to enable

---------------------------------------------------------------------------------------------------
Setting up LEMP server
sudo apt update
sudo apt install nginx

sudo apt install mysql-server
sudo mysql_secure_installation
sudo mysql

sudo apt install sqlite3
 
sudo apt install software-properties-common
sudo add-apt-repository ppa:ondrej/php
sudo apt update
sudo apt install php8.3
sudo apt install php8.3-cli php8.3-mysql php8.3-fpm php8.3-gd php8.3-mbstring php8.3-xml php8.3-curl
php -v
To set the default php version
	sudo update-alternatives --set php /usr/bin/php<version>

sudo mkdir /var/www/craigzearfoss.com
sudo chown -R $USER:$USER /var/www/your_domain
sudo nano /etc/nginx/sites-available/your_domain

server {
    listen 80;
    server_name your_domain www.your_domain;
    root /var/www/your_domain;

    index index.html index.htm index.php;

    location / {
        try_files $uri $uri/ =404;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php7.4-fpm.sock;
     }

    location ~ /\.ht {
        deny all;
    }

}

sudo ln -s /etc/nginx/sites-available/your_domain /etc/nginx/sites-enabled/
sudo unlink /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl reload nginx

nano /var/www/your_domain/index.html

installing composer
----------------------
sudo apt update
sudo apt install php-cli unzip curl
cd ~
curl -sS https://getcomposer.org/installer -o /tmp/composer-setup.php
HASH=`curl -sS https://composer.github.io/installer.sig`
php -r "if (hash_file('SHA384', '/tmp/composer-setup.php') === '$HASH') { echo 'Installer verified'; } else { echo 'Installer corrupt'; unlink('composer-setup.php'); } echo PHP_EOL;"
sudo php /tmp/composer-setup.php --install-dir=/usr/local/bin --filename=composer
composer --version

install git
-----------
sudo apt update
sudo apt install git
git --version
git config --global user.name "Craig Zearfoss"
git config --global user.email "craigzearfoss@yahoo.com"


cloning github repo
sudo git clone https://github.com/craigzearfoss/portfolio.git demo.craigzearfoss.com
sudo chown -R ubuntu:ubuntu demo.craigzearfoss.com/



chmod 400 craigzearfoss_key.pem
ssh -i ~/Downloads/craigzearfoss_key.pem ubuntu@44.201.172.35

# Update packages
sudo apt update -y

# Install Nginx
sudo apt install nginx -y

# Start and enable Nginx
sudo systemctl start nginx
sudo systemctl enable nginx

#Install MySQL/MariaDB
sudo apt install mysql-server -y

#Start and enable the database service.

#Run the secure installation script to set a root password and secure the installation:
sudo mysql_secure_installation

#Install PHP and PHP-FPM
sudo apt install php-fpm php-mysql php-cli -y

#Start and enable PHP-FPM ????
sudo systemctl start php-fpm
sudo systemctl enable php-fpm

---------------------------------------------------------------
#Install git
sudo apt update
sudo apt install git
git --version
git config --global user.name "Craig Zearfoss"
git config --global user.email "craigzearfoss@gmail.com"

---------------------------------------------------------------
#Install composer
sudo apt update

#Install PHP, php-cli, unzip, and curl
sudo apt install php-cli unzip curl

#Download the installer script using curl.
curl -sS https://getcomposer.org/installer -o /tmp/composer-setup.php

#Verify the installer
HASH=`curl -sS https://composer.github.io/installer.sig`
php -r "if (hash_file('SHA384', '/tmp/composer-setup.php') === '$HASH') { echo 'Installer verified'; } else { echo 'Installer corrupt'; unlink('composer-setup.php'); }" echo PHP_EOL;

#Install Composer globally
#Move the composer.phar file to /usr/local/bin and rename it to composer for global access
sudo php /tmp/composer-setup.php --install-dir=/usr/local/bin --filename=composer

#Test the installation 
composer

---------------------------------------------------------------
#Install Node.js
sudo apt update
sudo apt install nodejs
node -v
sudo apt install npm

#Install NOde Version Manager (NVM)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.3/install.sh | bash
reopen you cmd terminal
nvm install 20
nvm use 20
node -v
npm -v

---------------------------------------------------------------
#In project directory
https://github.com/craigzearfoss/portfolio.git craigzearfoss.com
composer update
# might require:  
	sudo apt install php-mbstring
	sudo apt install php-xml
	composer global require laravel/pint
npm init -y
npm create vite@latest
npm run build
npm install bulma


#To restart php
 sudo systemctl restart php8.3-fpm.service





sudo ufw app list
sudo ufw allow 'Nginx HTTP'
sudo service ufw start
systemctl daemon-reload
ufw status


systemctl status nginx
curl -4 icanhazip.com


 ALTER USER 'root'@'localhost' IDENTIFIED BY 'APig1n4Poke!Z';

CREATE USER 'craigzearfoss'@'localhost' IDENTIFIED BY 'APig1n4Poke!Z';
GRANT ALL PRIVILEGES ON *.* TO 'craigzearfoss'@'localhost' WITH GRANT OPTION;

sudo chown -R www-data:www-data /var/www/craigzearfoss.com/storage
sudo chown -R www-data:www-data /var/www/craigzearfoss.com/bootstrap/cache

sudo chmod -R 775 /var/www/craigzearfoss.com/storage
sudo chmod -R 775 /var/www/craigzearfoss.com/bootstrap/cache

sudo usermod -a -G www-data ubuntu

sudo chown -R ubuntu:www-data storage
sudo chmod -R ug+w storage
sudo chmod -R 777 storage
php artisan cache:clear
composer dump-autoload



==============================================
sudo git clone https://github.com/craigzearfoss/portfolio.git demo.craigzearfoss.com

cd /var/www/demo.craigzearfoss.com

sudo chown -R www-data:www-data /var/www/demo.craigzearfoss.com/
#sudo chown -R www-data:www-data /var/www/demo.craigzearfoss.com/storage
#sudo chown -R www-data:www-data /var/www/demo.craigzearfoss.com/bootstrap/cache
#sudo chown -R www-data:www-data /var/www/demo.craigzearfoss.com/public

sudo chmod -R 775 /var/www/demo.craigzearfoss.com/
#sudo chmod -R 775 /var/www/demo.craigzearfoss.com/storage
#sudo chmod -R 775 /var/www/demo.craigzearfoss.com/bootstrap/cache
#sudo chmod -R 775 /var/www/demo.craigzearfoss.com/public

sudo usermod -a -G www-data ubuntu
sudo chmod -R 777 /var/www/demo.craigzearfoss.com/storage

composer update

sudo apt update
sudo apt install nodejs
sudo apt install npm

npm init -y
npm create vite@latest
npm run build
npm install bulma




php artisan cache:clear
composer dump-autoload

sudo systemctl start nginx
sudo systemctl start mysqld

---------------------------------------------------------------
#In project directory
https://github.com/craigzearfoss/portfolio.git craigzearfoss.com
composer update
# might require:  
	sudo apt install php-mbstring
	sudo apt install php-xml
	composer global require laravel/pint
npm init -y
npm create vite@latest
npm run build
npm install bulma

mysql -u craigzearfoss -p
mysql> create database demo_career;
mysql> create database demo_dictionary;
mysql> create database demo_personal;
mysql> create database demo_portfolio;
mysql> create database demo_system;


ls -al



AFTER creating a Laravel project generate an app key
php artisan key:generate
==========================================
git update process
git stash
git fetch
git pull
sudo chown -R www-data:www-data /var/www/craigzearfoss.com/
sudo chmod -R 775 /var/www/craigzearfoss.com/
