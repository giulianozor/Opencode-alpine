FROM --platform=linux/amd64 alpine:3.21 AS base
RUN apk add --no-cache bash curl ca-certificates git gcompat python3 make gcc g++ libc-dev tar unzip
RUN curl -fsSL https://bun.sh/install | bash
ENV PATH="/root/.bun/bin:$PATH"
WORKDIR /build

FROM base AS source
ARG OPENCODE_REF=v2.5.1
ARG OPENCODE_VERSION=2.5.1
ENV OPENCODE_VERSION=$OPENCODE_VERSION
ENV OPENCODE_CHANNEL=latest
RUN git clone --depth 1 --branch "$OPENCODE_REF" https://github.com/anomalyco/opencode.git .
RUN bun install --frozen-lockfile

FROM source AS build
ENV OPENCODE_TARGET=linux-x64-baseline-musl
WORKDIR /build/packages/cli
RUN bun run script/build.ts --skip-web-ui

FROM scratch AS output
COPY --from=build /build/packages/cli/dist/cli-linux-x64-baseline-musl /output/
