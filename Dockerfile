# syntax=docker/dockerfile:1
FROM ubuntu:24.04
RUN apt-get -y update && apt-get install -y --no-install-recommends wget \
    && wget --no-check-certificate https://opengene.org/fastp/fastp.1.0.1 \
    && mv fastp.1.0.1 /usr/local/bin/fastp \
    && chmod +x /usr/local/bin/fastp
WORKDIR /
ENTRYPOINT ["/usr/local/bin/fastp"]