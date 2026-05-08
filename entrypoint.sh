#!/bin/bash

echo "[+] Iniciando SSH..."
/usr/sbin/sshd -D -e &

echo "[+] Lab listo 🚀"
echo "[+] Conectate con: ssh lnn0v4@localhost -p 2222"
echo "[+] Contraseña: lnn0v4"
echo "[+] Ver permisos sudo: sudo -l"

tail -f /dev/null
