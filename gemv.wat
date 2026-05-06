(module

  (memory 3)

  (export "memory" (memory 0))

  (func $gemv32 (export "gemv32")
    (local $row i32)
    (local $col i32)

    (local $optr i32)

    (local $tmp f64)

    i32.const 0
    local.set $row

    (loop $lrow
      ;; init the out vec
      local.get $row
      i32.const 8
      i32.mul
      i32.const 131072
      i32.add
      local.tee $optr
      f64.const 0.0
      f64.store

      i32.const 0
      local.set $col
      (loop $col
        ;; load mat
        local.get $row
        i32.const 32
        i32.mul
        local.get $col
        i32.add
        i32.const 8
        i32.mul
        f64.load

        ;; load vec
        local.get $col
        i32.const 8
        i32.mul
        i32.const 65536
        i32.add
        f64.load

        ;; compute the mul
        f64.mul

        ;; load the out vec
        local.get $optr
        f64.load

        ;; add
        f64.add
        local.set $tmp

        ;; overwrite
        local.get $optr
        local.get $tmp
        f64.store

        local.get $col
        i32.const 1
        i32.add
        local.tee $col
        i32.const 32
        i32.lt_u
        br_if $col
      )
      local.get $row
      i32.const 1
      i32.add
      local.tee $row
      i32.const 32
      i32.lt_u
      br_if $lrow
    )
  )

  (func $gemv32_simd (export "gemv32_simd")
    (local $row i32)

    (local $mptr i32)
    (local $vptr i32)

    (local $optr i32)

    (local $tmp v128)

    ;; base ptr for vec
    i32.const 65536
    local.set $vptr

    i32.const 0
    local.set $row

    (loop $lrow
      ;; init the out vec
      v128.const i64x2 0 0
      local.set $tmp

      local.get $row
      i32.const 8
      i32.mul
      i32.const 131072
      i32.add
      local.set $optr

      ;; init the mat vec
      local.get $row
      i32.const 256
      i32.mul
      local.set $mptr

      ;; col 0,1
      ;; load mat
      local.get $mptr
      v128.load offset=0
      ;; load vec
      local.get $vptr
      v128.load offset=0
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 2,3
      ;; load mat
      local.get $mptr
      v128.load offset=16
      ;; load vec
      local.get $vptr
      v128.load offset=16
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 4,5
      ;; load mat
      local.get $mptr
      v128.load offset=32
      ;; load vec
      local.get $vptr
      v128.load offset=32
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 6,7
      ;; load mat
      local.get $mptr
      v128.load offset=48
      ;; load vec
      local.get $vptr
      v128.load offset=48
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 8,9
      ;; load mat
      local.get $mptr
      v128.load offset=64
      ;; load vec
      local.get $vptr
      v128.load offset=64
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 10,11
      ;; load mat
      local.get $mptr
      v128.load offset=80
      ;; load vec
      local.get $vptr
      v128.load offset=80
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 12,13
      ;; load mat
      local.get $mptr
      v128.load offset=96
      ;; load vec
      local.get $vptr
      v128.load offset=96
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 14,15
      ;; load mat
      local.get $mptr
      v128.load offset=112
      ;; load vec
      local.get $vptr
      v128.load offset=112
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 16,17
      ;; load mat
      local.get $mptr
      v128.load offset=128
      ;; load vec
      local.get $vptr
      v128.load offset=128
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 18,19
      ;; load mat
      local.get $mptr
      v128.load offset=144
      ;; load vec
      local.get $vptr
      v128.load offset=144
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 20,21
      ;; load mat
      local.get $mptr
      v128.load offset=160
      ;; load vec
      local.get $vptr
      v128.load offset=160
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 22,23
      ;; load mat
      local.get $mptr
      v128.load offset=176
      ;; load vec
      local.get $vptr
      v128.load offset=176
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 24,25
      ;; load mat
      local.get $mptr
      v128.load offset=192
      ;; load vec
      local.get $vptr
      v128.load offset=192
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 26,27
      ;; load mat
      local.get $mptr
      v128.load offset=208
      ;; load vec
      local.get $vptr
      v128.load offset=208
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 28,29
      ;; load mat
      local.get $mptr
      v128.load offset=224
      ;; load vec
      local.get $vptr
      v128.load offset=224
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; col 30,31
      ;; load mat
      local.get $mptr
      v128.load offset=240
      ;; load vec
      local.get $vptr
      v128.load offset=240
      ;; load the tmp
      local.get $tmp
      ;; madd
      f64x2.relaxed_madd
      ;; overwrite
      local.set $tmp

      ;; save to the out vec
      local.get $optr
      local.get $tmp
      f64x2.extract_lane 0
      local.get $tmp
      f64x2.extract_lane 1
      f64.add
      f64.store

      local.get $row
      i32.const 1
      i32.add
      local.tee $row
      i32.const 32
      i32.lt_u
      br_if $lrow
    )
  )
)
