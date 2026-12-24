set -e
mkdir -p wasm-filters
for manifest in */Cargo.toml */*/Cargo.toml; do
	cargo build --release --target wasm32-unknown-unknown --manifest-path "$manifest"
	for file in "$(dirname "$manifest")"/target/wasm32-unknown-unknown/release/*.wasm; do
		# keep the <name>_bg.wasm asset names of the previous releases
		cp "$file" "wasm-filters/$(basename "$file" .wasm)_bg.wasm"
	done
done
