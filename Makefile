.PHONY: proto clean test analyze \
        phone-dev phone-staging phone-prod \
        pad-dev pad-staging pad-prod \
        build-phone-dev build-phone-staging build-phone-prod \
        build-pad-dev build-pad-staging build-pad-prod \
        dev staging prod build-dev build-staging build-prod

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
#   make phone-dev DEVICE=emulator-5554

DEVICE_FLAG := $(if $(DEVICE),-d $(DEVICE),)

# Phone variants
phone-dev:
	flutter run --flavor phoneDev -t lib/main_phone_dev.dart $(DEVICE_FLAG)

phone-staging:
	flutter run --flavor phoneStaging -t lib/main_phone_staging.dart $(DEVICE_FLAG)

phone-prod:
	flutter run --flavor phoneProd -t lib/main_phone_prod.dart $(DEVICE_FLAG)

# Pad variants
pad-dev:
	flutter run --flavor padDev -t lib/main_pad_dev.dart $(DEVICE_FLAG)

pad-staging:
	flutter run --flavor padStaging -t lib/main_pad_staging.dart $(DEVICE_FLAG)

pad-prod:
	flutter run --flavor padProd -t lib/main_pad_prod.dart $(DEVICE_FLAG)

# Backwards-compat aliases — old `make dev/staging/prod` keeps working but now
# resolves to the phone variant. Remove once muscle memory has switched over.
dev: phone-dev
staging: phone-staging
prod: phone-prod

# --- build APK (release) -----------------------------------------------------

# Phone variants
build-phone-dev:
	flutter build apk --release --flavor phoneDev -t lib/main_phone_dev.dart

build-phone-staging:
	flutter build apk --release --flavor phoneStaging -t lib/main_phone_staging.dart

build-phone-prod:
	flutter build apk --release --flavor phoneProd -t lib/main_phone_prod.dart

# Pad variants
build-pad-dev:
	flutter build apk --release --flavor padDev -t lib/main_pad_dev.dart

build-pad-staging:
	flutter build apk --release --flavor padStaging -t lib/main_pad_staging.dart

build-pad-prod:
	flutter build apk --release --flavor padProd -t lib/main_pad_prod.dart

# Backwards-compat aliases for the old build commands.
build-dev: build-phone-dev
build-staging: build-phone-staging
build-prod: build-phone-prod

# --- quality gates -----------------------------------------------------------

test:
	flutter test

analyze:
	flutter analyze
