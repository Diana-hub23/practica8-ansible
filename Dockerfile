FROM ubuntu:24.04

# Instalar SSH y sudo
RUN apt update && apt install -y openssh-server sudo

# Crear usuario ansible con contraseña ansible
RUN useradd -m ansible && echo "ansible:ansible" | chpasswd

# Darle permisos sudo sin password
RUN usermod -aG sudo ansible && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Habilitar SSH
RUN mkdir /var/run/sshd

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
