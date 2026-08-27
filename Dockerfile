FROM swift:6.3.3-bookworm

WORKDIR /app

COPY . .

RUN apt-get update && \
    apt-get install -y --no-install-recommends haveged ca-certificates && \
    update-ca-certificates && \
    service haveged start && \
    rm -rf /var/lib/apt/lists/*

RUN git config --global http.postBuffer 524288000
RUN git config --global http.version HTTP/1.1
RUN git config --global http.sslVersion tlsv1.2

RUN swift package resolve

CMD ["echo", "SPM Dependencies resolved and ready for ScaResolver scan!"]
