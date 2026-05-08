# ============================================================
# HTB / CTF - GTFOBins Sudo Misconfiguration Lab
# ============================================================

FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# ------------------------------------------------------------
# 1. Paquetes
# ------------------------------------------------------------
RUN apt update && apt install -y \
    sudo \
    openssh-server \
    curl \
    wget \
    vim \
    nano \
    less \
    man-db \
    netcat-openbsd \
    socat \
    ftp \
    telnet \
    openssl \
    nmap \
    gcc \
    gdb \
    make \
    git \
    strace \
    ltrace \
    tmux \
    screen \
    sqlite3 \
    tcpdump \
    iptables \
    python3 \
    python3-pip \
    perl \
    ruby \
    php \
    nodejs \
    npm \
    lua5.3 \
    tcl \
    gawk \
    mawk \
    zsh \
    fish \
    ksh \
    tcsh \
    dash \
    zip \
    unzip \
    gzip \
    bzip2 \
    xz-utils \
    rsync \
    sed \
    grep \
    coreutils \
    util-linux \
    p7zip-full \
    cpio \
    openssh-client \
    tftp \
    systemd \
    ansible \
    cpanminus \
    default-jdk \
    procps \
    file \
    tree \
    iproute2 \
    inetutils-ping \
    dnsutils \
    && rm -rf /var/lib/apt/lists/*

# ------------------------------------------------------------
# 2. SSH
# ------------------------------------------------------------
RUN mkdir /var/run/sshd

COPY keys/ssh_host_ed25519_key /etc/ssh/ssh_host_ed25519_key
COPY keys/ssh_host_rsa_key /etc/ssh/ssh_host_rsa_key
COPY keys/ssh_host_ed25519_key.pub /etc/ssh/ssh_host_ed25519_key.pub
COPY keys/ssh_host_rsa_key.pub /etc/ssh/ssh_host_rsa_key.pub

RUN chmod 600 /etc/ssh/ssh_host_*_key && \
    chmod 644 /etc/ssh/ssh_host_*_key.pub

RUN echo "PermitRootLogin yes" >> /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config

# ------------------------------------------------------------
# 3. Usuario vulnerable
# ------------------------------------------------------------
RUN useradd -m -s /bin/bash lnn0v4 && \
    echo "lnn0v4:lnn0v4" | chpasswd

# ------------------------------------------------------------
# 4. Sudoers
# ------------------------------------------------------------
COPY sudoers.d /etc/sudoers.d/lnn0v4
RUN chmod 440 /etc/sudoers.d/lnn0v4

# ------------------------------------------------------------
# 5. Flag
# ------------------------------------------------------------
RUN echo "FLAG{sudo_misconfiguration_leads_to_root}" > /root/flag.txt && \
    chmod 600 /root/flag.txt

# ------------------------------------------------------------
# 6. Directorios útiles
# ------------------------------------------------------------
RUN mkdir -p /opt/privesc /opt/scripts /home/lnn0v4/tools && \
    chown -R lnn0v4:lnn0v4 /home/lnn0v4/tools

# ------------------------------------------------------------
# 7. Entrypoint
# ------------------------------------------------------------
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22

ENTRYPOINT ["/entrypoint.sh"]
