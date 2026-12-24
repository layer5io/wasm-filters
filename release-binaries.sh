set -e
rm -rf wasm-filters
mkdir wasm-filters
for manifest in */Cargo.toml */*/Cargo.toml; do
	out="$(dirname "$manifest")/target/wasm32-unknown-unknown/release"
	# a renamed crate leaves its old binary here
	rm -f "$out"/*.wasm
	cargo build --release --target wasm32-unknown-unknown --manifest-path "$manifest"
	for file in "$out"/*.wasm; do
		# keep the <name>_bg.wasm asset names of the previous releases
		cp "$file" "wasm-filters/$(basename "$file" .wasm)_bg.wasm"
	done
done
