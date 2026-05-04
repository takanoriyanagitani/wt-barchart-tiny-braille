#!/bin/sh

wsm="./bars2braille.wasm"

wrun(){
  local bars
  bars=$1
  readonly bars

  wasmer \
    run \
    --invoke bars2braille \
    "${wsm}" \
    ${bars} \
    2>/dev/null
}

for left in 0 1 2 3 4; do
  for right in 0 1 2 3 4; do
    i=$(( 0x${left}${right} ))
    converted=$( wrun $i )
    printf '%02x(%06x): ' $i $converted
    printf '%06x\n' $converted | xxd -r -ps
    echo
  done
done
