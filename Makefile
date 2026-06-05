.PHONY: proto clean dev staging prod build-dev build-staging build-prod test analyze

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

# --- run a flavor (debug) ----------------------------------------------------
# Pass DEVICE=<id> to target a specific device when several are connected:
#   make dev DEVICE=emulator-5554

DEVICE_FLAG := $(if $(DEVICE),-d $(DEVICE),)

dev:
	flutter run --flavor dev -t lib/main_dev.dart $(DEVICE_FLAG)

staging:
	flutter run --flavor staging -t lib/main_staging.dart $(DEVICE_FLAG)

prod:
	flutter run --flavor prod -t lib/main_prod.dart $(DEVICE_FLAG)

# --- build APK (release) -----------------------------------------------------

build-dev:
	flutter build apk --release --flavor dev -t lib/main_dev.dart

build-staging:
	flutter build apk --release --flavor staging -t lib/main_staging.dart

build-prod:
	flutter build apk --release --flavor prod -t lib/main_prod.dart

# --- quality gates -----------------------------------------------------------

test:
	flutter test

analyze:
	flutter analyze

