FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates \
 && curl -fL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip /tmp/x.zip xray -d /usr/local/bin \
 && chmod +x /usr/local/bin/xray \
 && rm /tmp/x.zip
COPY config.json /etc/config.json
CMD sed -i "s/UUID_HERE/$UUID/" /etc/config.json && exec /usr/local/bin/xray -config /etc/config.json
