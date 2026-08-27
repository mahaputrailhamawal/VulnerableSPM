FROM swift:6.3-jammy

WORKDIR /app

COPY . .

# 1. Perbesar buffer Git menjadi 500MB
RUN git config --global http.postBuffer 524288000
# 2. Paksa Git menggunakan HTTP/1.1 (menghindari error HTTP/2 multiplexing)
RUN git config --global http.version HTTP/1.1

RUN swift package resolve

CMD ["echo", "SPM Dependencies resolved and ready for ScaResolver scan!"]
