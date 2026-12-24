# a small optimized binary without debug info, useful for releases
build: clean
	cargo build --target=wasm32-unknown-unknown --release

# a large binary with debug info and no optimizations, useful
# while debugging
build-unoptimized: clean
	cargo +nightly build --target=wasm32-unknown-unknown --release

deploy:
	WASM_PATH=$(WASM_PATH) docker-compose up --build --remove-orphans

# shows only the logs related to WASM filter/singleton 
deploy-filtered:
	WASM_PATH=$(WASM_PATH) docker-compose up --build --remove-orphans | grep "\[wasm\]\|Starting"

run: build deploy

run-filtered: build deploy-filtered

clean:
	cargo clean
	rm -rf ./pkg
