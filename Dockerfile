FROM 31313143/new:latest

WORKDIR /usr/src/app

COPY . .

RUN MEGA_DIR=$(dirname $(find / -name "mega-login" 2>/dev/null | head -n 1)) && \
    if [ -n "$MEGA_DIR" ]; then ln -sf "$MEGA_DIR"/mega-* /usr/bin/; fi

ENTRYPOINT ["bash", "start.sh"]

