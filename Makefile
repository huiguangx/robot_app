.PHONY: proto clean

PROTO_DIR := proto
OUT_DIR := lib/generated
PROTOC_DART := $(HOME)/.pub-cache/bin/protoc-gen-dart

proto:
	protoc \
		--plugin=protoc-gen-dart=$(PROTOC_DART) \
		--dart_out=grpc:$(OUT_DIR) \
		-I$(PROTO_DIR) \
		-I/usr/include \
		$(PROTO_DIR)/*.proto

clean:
	rm -f $(OUT_DIR)/*.dart
