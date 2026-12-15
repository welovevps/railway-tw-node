FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates bash
RUN curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && unzip /tmp/xray.zip -d /usr/local/bin xray geoip.dat geosite.dat && chmod +x /usr/local/bin/xray && rm /tmp/xray.zip
RUN curl -L -o /tmp/wp.tar.gz https://github.com/pufferffish/wireproxy/releases/download/v1.0.9/wireproxy_linux_amd64.tar.gz && tar -xzf /tmp/wp.tar.gz -C /usr/local/bin wireproxy && chmod +x /usr/local/bin/wireproxy && rm /tmp/wp.tar.gz
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
CMD ["/entrypoint.sh"]
