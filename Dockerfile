FROM ubuntu:22.04

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    git cmake make gcc g++ wget unzip python3 pkg-config libnspr4-dev libnss3-dev \
    && rm -rf /var/lib/apt/lists/*

ENV ANDROID_NDK_VERSION=r25c
ENV ANDROID_NDK_HOME=/opt/android-ndk
RUN wget -q https://dl.google.com/android/repository/android-ndk-${ANDROID_NDK_VERSION}-linux.zip -O /tmp/ndk.zip \
    && unzip -q /tmp/ndk.zip -d /opt \
    && mv /opt/android-ndk-${ANDROID_NDK_VERSION} ${ANDROID_NDK_HOME} \
    && rm /tmp/ndk.zip

RUN git clone --depth 1 https://github.com/ambrop72/badvpn.git /badvpn

WORKDIR /badvpn
