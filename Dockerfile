FROM alpine:3.6

ARG TARGETARCH

ENV VER=2.12.0 METHOD=chacha20 PASSWORD=ss123456
ENV TLS_PORT=4433 PORT=8080

RUN apk add --no-cache curl \
  && curl -sL https://github.com/xiaokaixuan/gost-heroku/releases/download/v${VER}/gost_${VER}_linux_${TARGETARCH}.tar.gz | tar zx \
  && mv gost_${VER}_linux_${TARGETARCH} gost && chmod a+x gost/gost

WORKDIR /gost
EXPOSE ${TLS_PORT} ${PORT}

CMD exec /gost/gost -L=ss+mwss://${METHOD}:${PASSWORD}@:${TLS_PORT} -L=ss+mws://${METHOD}:${PASSWORD}@:${PORT}

