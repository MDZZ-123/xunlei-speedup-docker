FROM alpine:3.21

RUN apk add --no-cache bash curl jq openssl util-linux ca-certificates tzdata \
 && curl -fsSL \
    https://raw.githubusercontent.com/Sakamakiiizayoi/xunlei-speedup-oauth/main/xunlei-speedup.sh \
    -o /usr/local/bin/xunlei-speedup \
 && chmod 755 /usr/local/bin/xunlei-speedup

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 755 /usr/local/bin/entrypoint.sh

ENV TZ=Asia/Shanghai \
    XL_STATE_FILE=/data/state.json \
    XL_DEBUG_DIR=/data/debug \
    INTERVAL_SECONDS=2700

VOLUME ["/data"]

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
