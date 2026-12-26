
SECTION code_clib
SECTION code_math

PUBLIC l_z80n_mulu_16_16x8

   ex de,hl

l_z80n_mulu_16_16x8:

   ; multiplication of a 16-bit number by an 8-bit number into 16-bit product
   ;
   ; enter :  l = 8-bit multiplicand
   ;         de = 16-bit multiplicand
   ;
   ; exit  : hl = 16-bit product
   ;         carry reset
   ;
   ; uses  : af, de, hl

   ld h,d                      ; h = yh
   ld d,l                      ; d = x

   mul de                      ; x * yl
   ex de,hl
   mul de                      ; x * yh

   ld a,e                      ; cross product lsb
   add a,h                     ; add to msb final
   ld h,a                      ; hl = final

   ; 40 cycles, 10 bytes

   xor a
   ret
