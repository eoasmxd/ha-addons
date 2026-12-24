ARG BUILD_FROM=ghcr.io/eoasmxd/ddns-nano:latest
FROM ${BUILD_FROM}

USER root
RUN apk --no-cache add bash jq

WORKDIR /app
COPY run.sh /run.sh
RUN chmod +x /run.sh

ENTRYPOINT []
CMD ["/run.sh"]

