FROM --platform=linux/amd64 alpine:3.21 AS base
RUN apk add --no-cache bash curl ca-certificates git gcompat python3 make gcc g++ libc-dev
RUN curl -fsSL https://bun.sh/install | bash
ENV PATH="/root/.bun/bin:$PATH"
WORKDIR /build

FROM base AS source
ARG OPENCODE_REF=dev
ARG OPENCODE_VERSION=1.17.4
ENV OPENCODE_VERSION=$OPENCODE_VERSION
ENV OPENCODE_CHANNEL=latest
RUN git clone --depth 1 --branch "$OPENCODE_REF" https://github.com/anomalyco/opencode.git .
RUN bun install --frozen-lockfile

FROM source AS build
WORKDIR /build/packages/opencode
RUN sed -i '/^const allTargets:/,/^\]/c\const allTargets: any = [{ os: "linux", arch: "x64", abi: "musl", avx2: false }];' script/build.ts
RUN bun run script/build.ts --skip-embed-web-ui

FROM scratch AS output
COPY --from=build /build/packages/opencode/dist/opencode-linux-x64-baseline-musl /output/
