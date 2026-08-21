FROM swift:5.9-jammy

WORKDIR /app

COPY . .

RUN swift package resolve

CMD ["echo", "SPM Dependencies resolved and ready for ScaResolver scan!"]
