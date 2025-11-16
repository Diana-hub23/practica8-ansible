📌 Práctica 8 – Automatización con Ansible

Este proyecto forma parte de las prácticas del módulo de Centro de Cómputos / Infraestructura, donde se automatiza la configuración de múltiples servidores usando Ansible y contenedores Docker.

La práctica consiste en crear varios contenedores que simulan servidores, configurar un usuario especial, crear directorios y archivos, instalar paquetes y ejecutar comandos, todo de forma totalmente automatizada mediante un playbook.

🎯 Objetivos de la práctica

Configurar un entorno de automatización con Ansible.

Crear un Dockerfile que despliegue servidores Linux con SSH.

Levantar múltiples servidores usando docker-compose.

Crear inventarios e incluirlos en Ansible.

Ejecutar tareas automatizadas como:

Actualizar paquetes APT

Crear usuarios

Crear carpetas y archivos

Instalar programas

Ejecutar comandos

Verificar conectividad con Ansible usando ansible -m ping.

Automatizar todo mediante un solo archivo: playbook.yml

🧩 Estructura del repositorio
practica8-ansible/
│
├── Dockerfile
├── docker-compose.yml
├── ansible.cfg
├── inventario.ini
└── playbook.yml

📁 Explicación de cada archivo
🔹 Dockerfile

Crea un servidor Ubuntu con:

OpenSSH Server instalado

Usuario ansible con contraseña ansible

Permisos sudo sin contraseña

SSH configurado correctamente para la conexión remota

🔹 docker-compose.yml

Define 5 contenedores, cada uno simulando un servidor:

server1

server2

server3

server4

server5

Cada servidor expone un puerto SSH diferente.

🔹 inventario.ini

Archivo de inventario usado por Ansible para saber:

Qué servidores existen

IP o hostname

Puerto

Usuario

Contraseña

🔹 ansible.cfg

Configura Ansible para:

Usar este inventario por defecto

Permitir conexión SSH usando claves o contraseña

Evitar warnings innecesarios

🔹 playbook.yml

Archivo principal de automatización con las tareas:

Actualizar paquetes (apt upgrade)

Crear usuario itla

Crear carpeta /home/itla/app

Crear archivo /home/itla/app/hola.txt

Instalar “cowsay”

Ejecutar un comando de prueba

🚀 Cómo usar este proyecto
1️⃣ Clonar el repositorio
git clone https://github.com/Diana-hub23/practica8-ansible.git
cd practica8-ansible

2️⃣ Construir la imagen Docker
docker build -t ansible-server .

3️⃣ Levantar los 5 servidores
docker-compose up -d

4️⃣ Probar conexión con Ansible
ansible servers -m ping


Salida esperada:
✔️ “pong” en los 5 servidores

5️⃣ Ejecutar el playbook
ansible-playbook playbook.yml
