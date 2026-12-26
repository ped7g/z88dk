; 2017 dom / feilipu
; 2017 aralbrec - slightly faster
; 2026 ped7g - 15T faster

SECTION code_clib
SECTION code_math

PUBLIC l_z80n_mulu_16_16x16

l_z80n_mulu_16_16x16:

   ; multiplication of two 16-bit numbers into a 16-bit product
   ;
   ; enter : de = 16-bit multiplicand
   ;         hl = 16-bit multiplicand
   ;
   ; exit  : hl = 16-bit product
   ;         carry reset
   ;
   ; uses  : af, c, de, hl

   ld c,e                      ; c = xl
   ld e,l                      ; e = yl
   mul de                      ; xh * yl
   ld a,e                      ; first part of r:8:15
   ld e,c                      ; e = xl
   ld d,h                      ; d = yh
   mul de                      ; yh * xl
   add a,e                     ; second part of r:8:15
   ld e,c                      ; e = xl
   ld d,l                      ; d = yl
   mul de                      ; yl * xl (e = r:0:7)
   add a,d                     ; last part of r:8:15
   ld h,a
   ld l,e                      ; hl = final

   ; 68 cycles, 17 bytes

   xor a
   ret
