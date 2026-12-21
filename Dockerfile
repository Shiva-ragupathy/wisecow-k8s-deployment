FROM ubuntu:24.04

LABEL maintainer="Shiva"
LABEL description="Wisecow application container"

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/usr/games:${PATH}"

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY wisecow.sh /app/wisecow.sh

RUN chmod +x /app/wisecow.sh

EXPOSE 4499

CMD ["bash", "/app/wisecow.sh"]
