# Find the hidden bug: a small Design Verification demo

A practice exercise by Electronics Geek for freshers.

`mult.v` multiplies two numbers from 0 to 15 by reading the answer from a table. One entry in `table.hex` is wrong. Your job is to catch it.

## Run

Install [Icarus Verilog](https://steveicarus.github.io/iverilog/), open a terminal in this folder, then:

```sh
iverilog -g2012 -o quick mult.v quick_tb.v
vvp quick                 # 3 tests, everything looks fine

iverilog -g2012 -o sim mult.v verify_tb.sv
vvp sim +tests=100        # 0 errors, but only 31% coverage
vvp sim +tests=200        # the bug is found
```

Now fix it: copy `table_fixed.hex` over `table.hex` and run `vvp sim +tests=2000`. You should see 0 errors and 100% coverage.

## Files

| File | What it is |
|---|---|
| `mult.v` | the design |
| `quick_tb.v` | a quick test with 3 inputs |
| `verify_tb.sv` | the testbench: random inputs, checking, coverage |
| `table.hex` | the table with the hidden bug |
| `table_fixed.hex` | the correct table |

## Your turn

If you could run only 10 tests, which 10 would you choose?

Telegram: https://telegram.dog/electronicsgeekchannel
