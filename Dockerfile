FROM swift:6.3.3-jammy

WORKDIR /app

# 1. Install Ruby, Git, dan utilitas build yang dibutuhkan oleh CocoaPods
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    ruby-full \
    rubygems \
    build-essential \
    git && \
    update-ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# 2. Install CocoaPods secara global
RUN gem install cocoapods

COPY . .

# 3. Resolve dependensi Swift Package Manager
RUN swift package resolve

ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# 4. Resolve dependensi CocoaPods 
# (Memerlukan flag --allow-root karena secara default CocoaPods menolak dieksekusi oleh user root di dalam Docker)
RUN unset SWIFT_VERSION && pod install --allow-root

CMD ["echo", "SPM Dependencies resolved and ready for ScaResolver scan!"]
