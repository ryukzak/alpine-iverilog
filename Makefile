IMAGE ?= ryukzak/alpine-iverilog
TAG ?= latest

.PHONY: push

push:
	docker build -t $(IMAGE):$(TAG) .
	docker push $(IMAGE):$(TAG)
