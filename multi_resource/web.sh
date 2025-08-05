#!/bin/bash
yum install wget unzip httpd -y
systemctl start httpd
systemctl enable httpd
wget https://www.tooplate.com/zip-templates/2139_neural_portfolio.zip
unzip -o 2139_neural_portfolio.zip
cp -r 2139_neural_portfolio/* /var/www/html/
systemctl restart httpd
