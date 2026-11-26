IMAGE ?= ryukzak/alpine-iverilog
TAG ?= latest
PLATFORMS ?= linux/amd64,linux/arm64
BUILDER ?= multiarch

.PHONY: push builder

builder:
	docker buildx inspect $(BUILDER) >/dev/null 2>&1 || \
		docker buildx create --name $(BUILDER) --driver docker-container

push: builder
	docker buildx build --builder $(BUILDER) \
		--platform $(PLATFORMS) \
		-t $(IMAGE):$(TAG) \
		--push .
