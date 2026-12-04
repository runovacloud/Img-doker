#!/bin/bash
# Wajib ada ROOT_PASSWORD, kalau tidak container berhenti.
if [ -z "$ROOT_PASSWORD" ]; then
  echo "ROOT_PASSWORD belum diatur" >&2
  exit 1
fi

echo "root:${ROOT_PASSWORD}" | chpasswd

# Izinkan login root pakai password
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Kunci host dibuat saat start pertama
ssh-keygen -A

# Simpan variabel env supaya terlihat di sesi SSH
printenv | grep -E '^(RAILWAY_|PATH=)' | sed 's/^/export /' > /etc/profile.d/railway-env.sh 2>/dev/null || true

mkdir -p /run/sshd
exec /usr/sbin/sshd -D -e
