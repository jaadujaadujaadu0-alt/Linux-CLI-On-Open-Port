FROM alpine:latest

# Install SSH, sudo, tmux, and other useful tools
RUN apk add --no-cache openssh-server sudo tmux bash

# Create a non‑root user with sudo rights
RUN adduser -D -s /bin/bash user && \
    echo "user:changeme" | chpasswd && \
    echo "user ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Configure SSH to listen on port 80
RUN sed -i 's/#Port 22/Port 80/' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Create .ssh directory for future key authentication
RUN mkdir -p /home/user/.ssh && chown user:user /home/user/.ssh && chmod 700 /home/user/.ssh

# Expose port 80
EXPOSE 80

# Start SSH daemon
CMD ["/usr/sbin/sshd", "-D"]
