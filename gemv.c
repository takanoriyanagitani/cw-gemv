#include <stdint.h>

#include <wasm_simd128.h>

static double imat[1024];
static double ivec[32];

static double ovec[32];

double* pmat(){ return imat; }
double* pvec(){ return ivec; }

double* pout(){ return ovec; }

double gemv32(){
	for (int32_t row=0; row<32; row++){
		double o = 0.0;
		for (int32_t col=0; col<32; col++){
			double im = imat[32*row + col];
			double iv = ivec[col];
			o += im*iv;
		}
		ovec[row] = o;
	}

	return ovec[31];
}
