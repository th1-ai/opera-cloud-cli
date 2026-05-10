.PHONY: build test lint install clean

build:
	go build -o bin/opera-nor1-pp-cli ./cmd/opera-nor1-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/opera-nor1-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/opera-nor1-pp-mcp ./cmd/opera-nor1-pp-mcp

install-mcp:
	go install ./cmd/opera-nor1-pp-mcp

build-all: build build-mcp
