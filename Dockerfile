FROM ubuntu:16.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY nimjam/ /app/

WORKDIR /app/ninjam/server

RUN make

EXPOSE 2049

CMD ["./ninjamsrv", "example.cfg"]

