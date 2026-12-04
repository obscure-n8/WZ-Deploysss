
FROM 31313143/new:latest

WORKDIR /usr/src/app

COPY . .

ENTRYPOINT ["bash", "start.sh"]
