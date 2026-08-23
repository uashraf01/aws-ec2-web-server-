#!/bin/bash
set -euxo pipefail
 
PROJECT_REPOSITORY="https://github.com/uashraf01/aws-ec2-web-server-.git"
TEMPORARY_DIRECTORY="/tmp/aws-ec2-web-server"
WEB_DIRECTORY="/var/www/html"
 
dnf update -y
dnf install -y httpd git
systemctl enable --now httpd
 
rm -rf "${TEMPORARY_DIRECTORY}"
git clone --depth 1 "${PROJECT_REPOSITORY}" "${TEMPORARY_DIRECTORY}"
 
rm -rf "${WEB_DIRECTORY:?}"/*
cp -r "${TEMPORARY_DIRECTORY}/site/." "${WEB_DIRECTORY}/"
chown -R apache:apache "${WEB_DIRECTORY}"
find "${WEB_DIRECTORY}" -type d -exec chmod 755 {} \;
find "${WEB_DIRECTORY}" -type f -exec chmod 644 {} \;
 
systemctl restart httpd
echo "EC2 website deployment completed successfully."
