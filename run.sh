#!/bin/sh
# Usage: ./run.sh counter|fifo|alu [buggy]
case "$1" in
  counter) dir=01_counter ;;
  fifo)    dir=02_fifo ;;
  alu)     dir=03_alu ;;
  *) echo "Usage: ./run.sh counter|fifo|alu [buggy]"; exit 1 ;;
esac
file=$1
[ "$2" = "buggy" ] && file=${1}_buggy
iverilog -g2012 -o sim.out "$dir/$file.sv" "$dir/tb_$1.sv" && vvp sim.out
