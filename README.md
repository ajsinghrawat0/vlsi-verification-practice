# VLSI Design Verification Practice

Small designs with SystemVerilog testbenches for freshers who want to practise Design Verification. Each design also has a **buggy** version. Run the testbench, read the FAIL messages and find the bug.

## Designs

| Folder | Design | What you practise |
|---|---|---|
| `01_counter` | 4-bit counter | reset, enable, wrap around |
| `02_fifo` | 8x8 synchronous FIFO | scoreboard, full and empty |
| `03_alu` | 8-bit ALU | corner cases, random tests |
| `04_hidden_bug_multiplier` | 4-bit multiplier with one hidden bug | random tests, coverage |

## How to run

Install [Icarus Verilog](https://steveicarus.github.io/iverilog/), then:

```sh
./run.sh fifo          # correct design, should print PASS
./run.sh fifo buggy    # buggy design, should print FAIL lines
```

Use `counter`, `fifo` or `alu`.

`04_hidden_bug_multiplier` has its own steps in [its README](04_hidden_bug_multiplier/README.md).

## How to practise

1. Read the correct testbench, not the correct design.
2. Run the buggy version and study the failures.
3. Fix `*_buggy.sv` until it prints PASS.
4. Only then compare with the correct design.

Also try the [interview questions](interview_questions.md).

## Contribute

Found a mistake or want to add a design? Open an issue or a pull request.

## License

MIT
