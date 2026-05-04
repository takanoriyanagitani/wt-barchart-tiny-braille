(module
  (func $bars2braille (export "bars2braille") (param $bars i32) (result i32)
    ;; input: bar info(1 byte)
    ;;   (  0%,   0%) -> 0x0000_0000
    ;;   (  0%,  25%) -> 0x0000_0001
    ;;   (  0%,  50%) -> 0x0000_0002
    ;;   (  0%, 100%) -> 0x0000_0004
    ;;   (100%, 100%) -> 0x0000_0044
    ;; output: braille pattern as 2 bars

    (local $l i32)
    (local $r i32)

    local.get $bars
    i32.const 0x0000_000f
    i32.and
    local.set $r

    local.get $bars
    i32.const 4
    i32.shr_u
    local.tee $l

    ;; bit 0: left > 3
    i32.const 3
    i32.gt_u

    ;; bit 1: left > 2
    local.get $l
    i32.const 2
    i32.gt_u
    i32.const 1
    i32.shl
    i32.or

    ;; bit 2: left > 1
    local.get $l
    i32.const 1
    i32.gt_u
    i32.const 2
    i32.shl
    i32.or

    ;; bit 3: right > 3
    local.get $r
    i32.const 3
    i32.gt_u
    i32.const 3
    i32.shl
    i32.or

    ;; bit 4: right > 2
    local.get $r
    i32.const 2
    i32.gt_u
    i32.const 4
    i32.shl
    i32.or

    ;; bit 5: right > 1
    local.get $r
    i32.const 1
    i32.gt_u
    i32.const 5
    i32.shl
    i32.or

    ;; bit 6: always 0

    ;; bit 7: always 1
    i32.const 0x0000_0080
    i32.or

    ;; bit 8: left > 0
    local.get $l
    i32.const 0
    i32.gt_u
    i32.const 8
    i32.shl
    i32.or

    ;; bit 9: right > 0
    local.get $r
    i32.const 0
    i32.gt_u
    i32.const 9
    i32.shl
    i32.or

    ;; base
    ;;                                     98 7654 3210
    ;;        0b0000_0000_1110_0010_1010_0000_0000_0000
    ;;             0    0    e    2    a    0    0    0
    i32.const 0x00e2_a000
    i32.or
  )
)
