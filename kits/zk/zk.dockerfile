FROM docker.io/library/debian:trixie-slim AS build
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*
RUN releases=https://github.com/zk-org/zk/releases \
    && latest=$(curl -fsS -o /dev/null -w '%{redirect_url}' "$releases/latest") \
    && version=${latest##*/} \
    && curl -fsSL "$releases/download/$version/zk-$version-linux-amd64.tar.gz" -o /zk.tar.gz \
    && tar -xzf /zk.tar.gz -C / zk

FROM scratch
COPY --from=build /zk /usr/local/bin/zk
