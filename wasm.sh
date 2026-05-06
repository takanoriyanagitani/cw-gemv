#!/bin/sh

src="./gemv.c"
dst="./gemv32.wasm"

zig \
	cc \
	-target wasm32-freestanding \
	-msimd128 \
	-mrelaxed-simd \
	-nostdlib \
	-Oz \
	-Wl,--strip-all \
	-fno-sanitize=undefined \
	-Wl,--no-entry \
	-Wl,--export="gemv32" \
	-Wl,--export="pmat" \
	-Wl,--export="pvec" \
	-Wl,--export="pout" \
	-o "${dst}" \
	"${src}"
