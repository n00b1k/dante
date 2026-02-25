FROM alpine:3.23.3

LABEL maintainer="n00b1k"
LABEL version="1.0.2"

ENV TZ=UTC

# Устанавливаем dante-server
RUN apk add --no-cache dante-server tzdata \
    && mkdir -p /var/log/dante

# Копируем конфиг
COPY danted.conf /etc/danted.conf

EXPOSE 1080

# В Alpine бинарник называется sockd
CMD ["/usr/sbin/sockd", "-f", "/etc/danted.conf", "-N", "1"]
