FROM docker:cli

RUN apk add --no-cache git
COPY --chmod=755 builder.sh /usr/local/bin/builder
ENTRYPOINT ["/usr/local/bin/builder"]
