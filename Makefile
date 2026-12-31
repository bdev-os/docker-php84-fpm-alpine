ifneq (,$(wildcard .env))
    include .env
    export
endif

DOCKERHUB_USER ?= bracodev
IMAGE_NAME ?= php84-fpm-alpine
IMAGE_TAG ?= 8.4.0
PLATFORMS ?= linux/amd64,linux/arm64
FULL_IMAGE := $(DOCKERHUB_USER)/$(IMAGE_NAME)

.PHONY: login build push multiarch verify

login:
	docker login

build:
	docker build --pull -t $(FULL_IMAGE):$(IMAGE_TAG) -t $(FULL_IMAGE):latest .

push: build
	docker push $(FULL_IMAGE):$(IMAGE_TAG)
	docker push $(FULL_IMAGE):latest

multiarch:
	docker buildx build --pull --platform $(PLATFORMS) \
		-t $(FULL_IMAGE):$(IMAGE_TAG) \
		-t $(FULL_IMAGE):latest \
		--push .

verify:
	docker run --rm --entrypoint php $(FULL_IMAGE):$(IMAGE_TAG) -v
	docker run --rm --entrypoint php $(FULL_IMAGE):$(IMAGE_TAG) -m
	docker run --rm --entrypoint composer $(FULL_IMAGE):$(IMAGE_TAG) --version