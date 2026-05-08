# sudo-privilege-escalation-lab
Laboratorio educativo de escalada de privilegios en Linux mediante configuraciones inseguras de sudo y técnicas GTFOBins usando Docker.
## 📖 ¿De qué trata?

Sudo permite ejecutar comandos con privilegios elevados de forma controlada. Sin embargo, una mala configuración de sudo — especialmente el uso de `NOPASSWD` en binarios peligrosos — puede permitir que un atacante escale privilegios fácilmente hasta root.

Este laboratorio simula un entorno Linux vulnerable donde múltiples binarios comunes tienen permisos sudo inseguros basados en técnicas GTFOBins. El objetivo es practicar enumeración, explotación y escalada de privilegios como en escenarios reales de pentesting, CTFs y máquinas de HackTheBox.

El entorno incluye intérpretes, editores, herramientas de red, gestores de paquetes y utilidades del sistema que pueden explotarse para obtener una shell root.

# 🗂️ Estructura del repositorio

```txt
.
├── dockerfile
├── entrypoint.sh
├── keys
│   ├── ssh_host_ed25519_key
│   ├── ssh_host_ed25519_key.pub
│   ├── ssh_host_rsa_key
│   └── ssh_host_rsa_key.pub
└── sudoers.d
```

---

# ⚙️ Setup — Levantar el laboratorio

## ✅ Requisitos

- Docker instalado
- Puerto `2222` disponible

---

# 🚀 Paso 1 — Clonar el repositorio

```bash
git clone https://github.com/lnn0v4/sudo-privilege-escalation-lab.git

cd sudo-privilege-escalation-lab
```

---

# 🔑 Paso 2 — Generar SSH host keys fijas (solo una vez)

```bash
mkdir -p keys

ssh-keygen -t ed25519 -f keys/ssh_host_ed25519_key -N ""

ssh-keygen -t rsa -b 4096 -f keys/ssh_host_rsa_key -N ""
```
⚠️ Las host keys fijas evitan el error:

```txt
WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED
```

cada vez que reconstruyes el contenedor.

---

# 🐳 Paso 3 — Build y Run

## Build

```bash
docker build --no-cache -t sudo_lab .
```

## Run

```bash
docker run -d -p 2222:22 --name sudolab sudo_lab
```

---

# 📋 Paso 4 — Verificar que el laboratorio está listo

```bash
docker logs sudolab
```

---

# 🔐 Paso 5 — Conectarse por SSH

```bash
ssh lnn0v4@localhost -p 2222
```

Password:

```txt
lnn0v4
```

---

# ⚠️ Paso 6 — Si aparece:

```txt
WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED
```

Ejecuta:

```bash
ssh-keygen -f "$HOME/.ssh/known_hosts" -R "[localhost]:2222"
```

y vuelve a conectarte.

---


# ⚠️ Disclaimer

Este proyecto fue creado únicamente con fines educativos y de entrenamiento ético en ciberseguridad.

No debe utilizarse contra sistemas sin autorización.



















