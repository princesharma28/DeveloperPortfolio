# System Profile

> **Evidence status: PENDING.** Fill this table from the actual output of `lscpu`, `free -h`, `lsblk`, and `uname -a` on the Linux computer used for the lab. Do not guess hardware values.

| Component | Specification |
| --- | --- |
| CPU model | PENDING — copy model name from `lscpu` |
| CPU cores | PENDING — copy core count from `lscpu` |
| Total RAM | PENDING — copy total from `free -h` |
| Available RAM | PENDING — copy available from `free -h` |
| Primary storage size | PENDING — identify the system disk in `lsblk` |
| Primary storage type | PENDING — use `ROTA` in `lsblk` (0 usually indicates non-rotational; verify device documentation if unclear) |
| Operating system | PENDING — identify from `/etc/os-release` |
| Kernel version | PENDING — copy from `uname -a` |

## Binary Number Representation

### Decimal 75 to binary

Divide repeatedly by 2 and read the remainders from bottom to top:

| Division | Remainder |
| --- | ---: |
| 75 ÷ 2 = 37 | 1 |
| 37 ÷ 2 = 18 | 1 |
| 18 ÷ 2 = 9 | 0 |
| 9 ÷ 2 = 4 | 1 |
| 4 ÷ 2 = 2 | 0 |
| 2 ÷ 2 = 1 | 0 |
| 1 ÷ 2 = 0 | 1 |

Reading upward gives **75₁₀ = 1001011₂**.

### Binary 110101 to decimal

Using positional weights from right to left:

`110101₂ = 1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰`

`= 32 + 16 + 0 + 4 + 0 + 1 = 53`

Therefore, **110101₂ = 53₁₀**.

Computers use binary internally because digital circuits can reliably represent information using two stable states, commonly interpreted as 0 and 1.

## Required command outputs

See `commands_output.txt`. Replace its pending note with the genuine output collected using the commands in `README.md`.
