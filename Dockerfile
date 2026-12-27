FROM ghcr.io/linuxserver/baseimage-selkies:debiantrixie

ENV TITLE=OSCAR

ARG TARGETPLATFORM
ARG TARGETARCH
ARG TARGETVARIANT

ARG OSCAR_VERSION=2.2.0
ARG OSCAR_FOLDER=2.2.0

RUN printf '%s' "Building for TARGETPLATFORM=${TARGETPLATFORM}" \
    && printf '%s' ", TARGETARCH=${TARGETARCH}" \
    && printf '%s' ", TARGETVARIANT=${TARGETVARIANT} \n"

RUN apt-get update -y && \
    apt-get install -y --no-install-recommends wget cron

RUN if [ "${TARGETARCH}" = "arm64" ]; then \
        wget -nv -O /tmp/oscar.deb https://www.sleepfiles.com/OSCAR/${OSCAR_FOLDER}/oscar20_${OSCAR_VERSION}-Debian13_arm64-Qt6.deb; \
    else \
        wget -nv -O /tmp/oscar.deb https://www.sleepfiles.com/OSCAR/${OSCAR_FOLDER}/oscar20_${OSCAR_VERSION}-Debian13_amd64-Qt6.deb; \
    fi

RUN apt install -y /tmp/oscar.deb && \
    rm /tmp/oscar.deb && \
    rm -rf /var/lib/apt/lists

#RUN apk add --no-cache firefox
COPY /root /

# ports and volumes
EXPOSE 3000 3001
