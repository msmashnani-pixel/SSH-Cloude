FROM ubuntu:22.04
RUN apt-get update && apt-get install -y openssh-server
RUN mkdir /var/run/sshd
# ایجاد کاربر برای اتصال
RUN useradd -m -s /bin/bash sshuser
RUN echo 'sshuser:password123' | chpasswd
# اجازه ورود به SSH
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
EXPOSE 2222
CMD ["/usr/sbin/sshd", "-D"]
