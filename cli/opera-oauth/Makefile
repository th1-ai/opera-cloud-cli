.PHONY: build test lint install clean

build:
	go build -o bin/opera-oauth-pp-cli ./cmd/opera-oauth-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/opera-oauth-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/opera-oauth-pp-mcp ./cmd/opera-oauth-pp-mcp

install-mcp:
	go install ./cmd/opera-oauth-pp-mcp

build-all: build build-mcp
