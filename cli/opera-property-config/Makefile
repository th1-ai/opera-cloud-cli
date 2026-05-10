.PHONY: build test lint install clean

build:
	go build -o bin/opera-property-config-pp-cli ./cmd/opera-property-config-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/opera-property-config-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/opera-property-config-pp-mcp ./cmd/opera-property-config-pp-mcp

install-mcp:
	go install ./cmd/opera-property-config-pp-mcp

build-all: build build-mcp
