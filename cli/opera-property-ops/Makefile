.PHONY: build test lint install clean

build:
	go build -o bin/opera-property-ops-pp-cli ./cmd/opera-property-ops-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/opera-property-ops-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/opera-property-ops-pp-mcp ./cmd/opera-property-ops-pp-mcp

install-mcp:
	go install ./cmd/opera-property-ops-pp-mcp

build-all: build build-mcp
