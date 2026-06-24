#!/bin/bash

echo "|----------------------------|"
echo "OS VERSION"
echo "|----------------------------|"
cat /etc/os-release

echo
echo "|----------------------------|"
echo "USERS WITH BASH SHELL"
echo "|----------------------------|"
awk -F: '$7 == "/bin/bash" {print $1}' /etc/passwd

echo
echo "|----------------------------|"
echo "OPEN PORTS"
echo "|----------------------------|"
sudo ss -tulnp
