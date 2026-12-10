FROM ubuntu:26.04
LABEL org.opencontainers.image.authors="Jan Grewe <jan@faked.org>"
LABEL org.opencontainers.image.title="GitLab CI Android"
LABEL org.opencontainers.image.description="GitLab CI Image for Android SDK"

ENV ANDROID_SDK_ROOT="/sdk"
ENV ANDROID_HOME="${ANDROID_SDK_ROOT}"
ENV PATH="$PATH:${ANDROID_SDK_ROOT}/platform-tools"
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get -qq update \
 && apt-get install -qqy --no-install-recommends \
       curl \
       git-core \
       html2text \
       openjdk-21-jdk \
       locales \
 && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
RUN locale-gen en_US.UTF-8
ENV LANG='en_US.UTF-8' LANGUAGE='en_US:en' LC_ALL='en_US.UTF-8'

RUN rm -f /etc/ssl/certs/java/cacerts; \
    /var/lib/dpkg/info/ca-certificates-java.postinst configure

RUN mkdir -p $ANDROID_SDK_ROOT \
 && curl -s https://dl.google.com/android/cli/latest/linux_x86_64/android > ${ANDROID_SDK_ROOT}/android \
 && chmod +x ${ANDROID_SDK_ROOT}/android

ADD packages.txt /sdk
RUN xargs -a /sdk/packages.txt ${ANDROID_SDK_ROOT}/android sdk install
