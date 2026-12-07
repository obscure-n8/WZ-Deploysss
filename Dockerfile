FROM 31313143/new:latest

WORKDIR /usr/src/app

COPY . .

RUN MEGA_BIN=$(find / -name "mega-login" 2>/dev/null | head -n 1) && \
    if [ -n "$MEGA_BIN" ]; then ln -sf "$(dirname "$MEGA_BIN")"/mega-* /usr/bin/; fi

ENTRYPOINT ["bash", "start.sh"]
