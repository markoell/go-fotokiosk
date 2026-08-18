#!/bin/bash
set -e

# Generate Backend Go stubs
docker run --rm -v $(pwd):/app -w /app golang:alpine sh -c "\
  apk add --no-cache protoc && \
  go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.34.2 && \
  go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@v1.4.0 && \
  export PATH=\"\$PATH:\$(go env GOPATH)/bin\" && \
  cd backend && \
  go mod init github.com/markoell/go-fotokiosk/backend || true && \
  go get google.golang.org/grpc@v1.65.0 google.golang.org/protobuf@v1.34.2 && \
  mkdir -p helloworld && \
  protoc --go_out=helloworld --go_opt=paths=source_relative --go-grpc_out=helloworld --go-grpc_opt=paths=source_relative -I../proto ../proto/helloworld.proto && \
  go mod tidy"

# Generate Frontend JS/grpc-web stubs
docker run --rm -v $(pwd):/app -w /app node:20 sh -c "\
  apt-get update && apt-get install -y protobuf-compiler && \
  npm install -g grpc-web && \
  wget -qO /usr/local/bin/protoc-gen-grpc-web https://github.com/grpc/grpc-web/releases/download/1.5.0/protoc-gen-grpc-web-1.5.0-linux-x86_64 && \
  chmod +x /usr/local/bin/protoc-gen-grpc-web && \
  wget -qO - https://github.com/protocolbuffers/protobuf-javascript/releases/download/v3.21.4/protobuf-javascript-3.21.4-linux-x86_64.tar.gz | tar -xz -C /usr/local/bin --strip-components=1 bin/protoc-gen-js && \
  chmod +x /usr/local/bin/protoc-gen-js && \
  mkdir -p frontend/src/proto && \
  protoc -I=./proto ./proto/helloworld.proto \
    --js_out=import_style=commonjs,binary:./frontend/src/proto \
    --grpc-web_out=import_style=commonjs,mode=grpcwebtext:./frontend/src/proto"
