FROM debian:12-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      openssh-server ca-certificates curl wget git nano htop tmux \
      procps util-linux dnsutils iproute2 net-tools neofetch sudo \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /run/sshd

COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

EXPOSE 22
CMD ["/usr/local/bin/start.sh"]
