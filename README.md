# Opencode-alpine

Build a static musl binary of [opencode](https://github.com/anomalyco/opencode) for Alpine Linux using Docker `buildx`.

## Why

The official opencode releases ship glibc-linked binaries. This repo builds the `musl` variant from source so opencode runs natively on Alpine and other musl-based environments.

## Requirements

- Docker with BuildKit / `buildx` (for `--output type=local`)

## Usage

Build the binary into `./output/`:

```sh
make
```

The resulting binary ends up at `./output/output/bin/opencode`.

Install it to `/usr/local/bin/`:

```sh
make install
```

Clean up the output directory:

```sh
make clean
```

## Configuration

The following variables can be overridden on the `make` command line:

| Variable          | Default      | Description                          |
| ----------------- | ------------ | ------------------------------------ |
| `OUTPUT_DIR`      | `./output`   | Local directory for the built binary |
| `OPENCODE_REF`    | `v2.5.1`     | Git ref/branch of opencode to build  |
| `OPENCODE_VERSION`| `2.5.1`      | Version used for the build           |

Example:

```sh
make OPENCODE_VERSION=2.5.1
```

## How it works

1. A base Alpine image is prepared with build tooling and [Bun](https://bun.sh).
2. opencode is cloned at the requested ref and its dependencies are installed.
3. The build script targets only the `linux x64 (baseline musl)` binary via `OPENCODE_TARGET`, then the binary is built.
4. A `scratch` target copies only the resulting `cli-linux-x64-baseline-musl` artifact out of the image.

## License

See the [opencode](https://github.com/anomalyco/opencode) project for licensing details.