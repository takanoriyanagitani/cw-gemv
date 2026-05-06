//@ts-expect-error
import { readFile } from "node:fs/promises";

(async () => {
	/** @type {string} */
	const wasm = "./gemv.wasm";

	const pbytes = readFile(wasm);
	const pwasm = pbytes.then(WebAssembly.instantiate);

	const { instance } = await pwasm;
	const { exports } = instance;
	const { memory, gemv32_simd } = exports;

	const mview = new Float64Array(memory.buffer, 0, 1024);
	const vview = new Float64Array(memory.buffer, 65536, 32);

	const oview = new Float64Array(memory.buffer, 131072, 32);

	for (let row = 0; row < 32; row++) {
		for (let col = 0; col < 32; col++) {
			mview[32 * row + col] = row * col;
		}

		vview[row] = row;
	}

	const started = Date.now();
	const imax = 1048576;
	for (let i = 0; i < imax; i++) {
		gemv32_simd();
	}
	const finished = Date.now();
	console.info(`wat2wasm elapsed: ${finished - started}`);
	console.info(`wat2wasm sample: ${oview[31]}`);
})();

(async () => {
	/** @type {string} */
	const wasm = "./opt.wasm";

	const pbytes = readFile(wasm);
	const pwasm = pbytes.then(WebAssembly.instantiate);

	const { instance } = await pwasm;
	const { exports } = instance;
	const { memory, gemv32, pmat, pvec, pout } = exports;

	const mview = new Float64Array(memory.buffer, pmat(), 1024);
	const vview = new Float64Array(memory.buffer, pvec(), 32);

	const oview = new Float64Array(memory.buffer, pout(), 32);

	for (let row = 0; row < 32; row++) {
		for (let col = 0; col < 32; col++) {
			mview[32 * row + col] = row * col;
		}

		vview[row] = row;
	}

	const started = Date.now();
	const imax = 1048576;
	for (let i = 0; i < imax; i++) {
		gemv32();
	}
	const finished = Date.now();
	console.info(`c2wasm elapsed: ${finished - started}`);
	console.info(`c2wasm sample: ${oview[31]}`);
})();
