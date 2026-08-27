FROM swift:6.3-jammy

WORKDIR /app

COPY . .

RUN git config --global http.sslVerify false

RUN swift package resolve

CMD ["echo", "SPM Dependencies resolved and ready for ScaResolver scan!"]
