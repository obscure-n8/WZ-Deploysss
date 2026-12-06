FROM 31313143/new:latest

WORKDIR /usr/src/app

COPY . .

RUN find /opt /usr / -name "mega-*" -type f -exec ln -sf {} /usr/bin/ \; 2>/dev/null || true

ENTRYPOINT ["bash", "start.sh"]
