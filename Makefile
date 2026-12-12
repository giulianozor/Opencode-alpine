OUTPUT_DIR ?= ./output
DOCKERFILE ?= ./Dockerfile
OPENCODE_REF ?= v2.5.1
OPENCODE_VERSION ?= 2.5.1

.PHONY: all build extract clean

all: build

build:
	docker buildx build \
		--platform linux/amd64 \
		--build-arg OPENCODE_REF=$(OPENCODE_REF) \
		--build-arg OPENCODE_VERSION=$(OPENCODE_VERSION) \
		--output type=local,dest="$(OUTPUT_DIR)" \
		-f $(DOCKERFILE) \
		--target output .
	@echo "Output copied to $(OUTPUT_DIR)/"

extract: build

install: extract
	sudo mv $(OUTPUT_DIR)/output/bin/opencode /usr/local/bin/
	rm -rf $(OUTPUT_DIR)

clean:
	rm -rf $(OUTPUT_DIR)
