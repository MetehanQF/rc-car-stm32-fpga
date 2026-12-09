# Prototypes

One directory per prototype. Each holds the record of what was built, what was
tested, and what broke — the failures are the point, since they are the
requirements for the next iteration.

Firmware and hardware documentation live in the top-level `firmware/` and
`hardware/` directories rather than being duplicated per prototype; this folder
is the narrative.

| Prototype | Focus | Status |
|---|---|---|
| [01 — basic RC car](01-basic-rc-car/) | wireless control, motor control, power distribution, chassis | ✅ complete |
| [01b — FPGA controller](01b-fpga-controller/) | the same car driven by an FPGA instead of the STM32 | ✅ complete |
