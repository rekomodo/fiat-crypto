; Batched AVX-512 field addition for curve25519 (4 independent adds).
; Same 20-limb batch_add specification and layout as batch_avx_add.asm.
; Two ZMM groups process limbs 0-15; one YMM group handles limbs 16-19.
; The aligned ZMM moves require 64-byte-aligned input/output addresses.
;
; Calling convention: rdi=out, rsi=arg1, rdx=arg2.
; Check with: ./test-avx/run-tests.sh -n batch-avx-add-zmm -v

SECTION .text
	GLOBAL fiat_25519_batch_add

fiat_25519_batch_add:
	; groups 0-1: limbs 0-7
	vmovdqa64 zmm0, [rsi]
	vpaddq zmm0, zmm0, [rdx]
	vmovdqa64 [rdi], zmm0

	; groups 2-3: limbs 8-15
	vmovdqa64 zmm2, [rsi + 64]
	vpaddq zmm2, zmm2, [rdx + 64]
	vmovdqa64 [rdi + 64], zmm2

	; group 4: limbs 16-19
	vmovdqu ymm4, [rsi + 128]
	vpaddq ymm4, ymm4, [rdx + 128]
	vmovdqu [rdi + 128], ymm4

	vzeroupper
	ret
