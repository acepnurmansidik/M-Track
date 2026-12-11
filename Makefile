# Perintah build & run Cashy Tracking per environment.
#
#   local -> .env.local  (backend di mesin developer)
#   prod  -> .env.prod   (backend production)
#
# Env dibaca Flutter lewat --dart-define-from-file, sehingga berlaku sama
# untuk Android dan iOS. Argumen tambahan bisa diberikan lewat FLAGS, contoh:
#   make build-prod FLAGS="--build-name=1.0.1 --build-number=2"

FLUTTER ?= flutter
ENV_LOCAL := .env.local
ENV_PROD  := .env.prod
FLAGS ?=

LOCAL := --dart-define-from-file=$(ENV_LOCAL)
PROD  := --dart-define-from-file=$(ENV_PROD)

.DEFAULT_GOAL := help
.PHONY: help check-local check-prod \
	run-local run-prod \
	build-local build-local-ios \
	build-prod build-prod-aab build-prod-ios build-prod-ipa \
	clean

help: ## Tampilkan daftar perintah
	@grep -E '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*## "}; {printf "  make %-18s %s\n", $$1, $$2}'

check-local:
	@test -f $(ENV_LOCAL) || { echo "✗ $(ENV_LOCAL) tidak ditemukan. Salin dari .env.example."; exit 1; }

# Build prod ditolak jika ada nilai PUBLIC_* yang kosong, agar aplikasi
# production tidak terlanjur dirilis tanpa URL API / API key.
check-prod:
	@test -f $(ENV_PROD) || { echo "✗ $(ENV_PROD) tidak ditemukan. Salin dari .env.example."; exit 1; }
	@empty=$$(grep -E '^PUBLIC_[A-Z0-9_]+=[[:space:]]*$$' $(ENV_PROD) | cut -d= -f1); \
	if [ -n "$$empty" ]; then echo "✗ Nilai berikut di $(ENV_PROD) masih kosong:"; echo "$$empty" | sed 's/^/    /'; exit 1; fi
	@if grep -qE '^PUBLIC_API_BASE[A-Z0-9_]*=http://' $(ENV_PROD); then \
		echo "⚠ $(ENV_PROD) memakai http:// — sebaiknya https untuk production."; fi

# ---- Jalankan di emulator / simulator / device ---------------------------

run-local: check-local ## Jalankan app (debug) dengan .env.local
	$(FLUTTER) run $(LOCAL) $(FLAGS)

run-prod: check-prod ## Jalankan app (release) dengan .env.prod
	$(FLUTTER) run --release $(PROD) $(FLAGS)

# ---- Build lokal (.env.local) --------------------------------------------

build-local: check-local ## Android APK release dengan .env.local
	$(FLUTTER) build apk --release $(LOCAL) $(FLAGS)

build-local-ios: check-local ## iOS app release dengan .env.local
	$(FLUTTER) build ios --release $(LOCAL) $(FLAGS)

# ---- Build production (.env.prod) ----------------------------------------

build-prod: check-prod ## Android APK release dengan .env.prod
	$(FLUTTER) build apk --release $(PROD) $(FLAGS)

build-prod-aab: check-prod ## Android App Bundle (Play Store) dengan .env.prod
	$(FLUTTER) build appbundle --release $(PROD) $(FLAGS)

build-prod-ios: check-prod ## iOS app release dengan .env.prod
	$(FLUTTER) build ios --release $(PROD) $(FLAGS)

build-prod-ipa: check-prod ## iOS IPA (App Store / TestFlight) dengan .env.prod
	$(FLUTTER) build ipa --release $(PROD) $(FLAGS)

clean: ## Hapus hasil build
	$(FLUTTER) clean
