FROM swift:6.3-jammy

ENV GIT_SSL_NO_VERIFY=true

WORKDIR /app

COPY . .

RUN git config --global http.sslVerify false && \
    git config --global url."http://github.com/".insteadOf https://github.com/

RUN swift package resolve

CMD ["echo", "SPM Dependencies resolved and ready for ScaResolver scan!"]
