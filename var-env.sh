#!/bin/bash
#ver 1.0
sed -i 's|%OWNER%|'"$OWNER"'|g' /var/www/html/index.html
sed -i 's|%TYPE%|'"$TYPE"'|g' /var/www/html/index.html

echo "Script starting --- OK"

nginx -g 'daemon off;'

