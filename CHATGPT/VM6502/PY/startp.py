"""STARTP runner for VM6502D, using the py65emu API from MakefilePy.zip."""
from __future__ import annotations
import re
from pathlib import Path
from typing import Mapping, Optional, Any

PRIM = 0x086A
DEFAULT_CODE_START = 0x0800
DEFAULT_CODE_END = 0x0F52  # FINAL, exclusive; not _END_CODE
DEFAULT_STOP_PC = 0x085B  # NEX1


def load_symbols_from_listing(path: str | Path) -> dict[str, int]:
    """Read AS65 listing symbol-table entries (NAME : $1234)."""
    symbols: dict[str, int] = {}
    rx = re.compile(r"^\s*([A-Za-z_][A-Za-z0-9_]*)\s*:\s*\$([0-9A-Fa-f]{4})\s+")
    with open(path, "r", encoding="latin-1") as f:
        for line in f:
            m = rx.match(line)
            if m:
                symbols[m.group(1).upper()] = int(m.group(2), 16)
    return symbols


def vm_status(cpu, mmu=None) -> dict[str, Any]:
    """Non-destructive snapshot. Stack payloads are exposed raw, not guessed."""
    mmu = mmu or cpu.mmu
    r = cpu.r
    return {
        "CPU": {
            "PC": r.pc & 0xFFFF, "A": r.a & 0xFF, "X": r.x & 0xFF,
            "Y": r.y & 0xFF, "S": r.s & 0xFF, "P": r.p & 0xFF,
            "C": int(r.getFlag("C")), "I": int(r.getFlag("I")),
            "D": int(r.getFlag("D")),
        },
        "VM": {
            "PC_LO": mmu.read(0x11), "PC_HI": mmu.read(0x12),
            "PCY": mmu.read(0x19), "RSP_X": mmu.read(0x10),
        },
        "DSTACK_PAGE_RAW": [mmu.read(0x0100 + i) for i in range(256)],
        "RSTACK_ZERO_PAGE_RAW": [mmu.read(i) for i in range(0x80, 0x100)],
    }


def startp(cpu, primitive: str, symbols: Mapping[str, int], *, mmu=None,
           code_start: int = DEFAULT_CODE_START, code_end: int = DEFAULT_CODE_END,
           stop_pc: int = DEFAULT_STOP_PC, max_steps: int = 1_000_000,
           reset_stack_indices: bool = True, initial_y: int = 0) -> dict[str, Any]:
    """Run one P_ primitive through PRIM; name is INIT/P_INIT, never token P_INIT+1."""
    mmu = mmu or cpu.mmu
    if not primitive or not primitive.strip():
        raise ValueError("primitive name is empty")
    key = primitive.strip().upper()
    if not key.startswith("P_"):
        key = "P_" + key
    if key not in symbols:
        raise KeyError(f"primitive symbol {key!r} not found in symbol table")
    target = int(symbols[key])
    if not 0 <= target <= 0xFFFF:
        raise ValueError(f"invalid 6502 address for {key}: {target!r}")
    if target & 1:
        raise ValueError(f"{key}=${target:04X} is odd; expected machine-code entry, not threaded token")

    # PRIM trampoline ABI: STX JA_LO; STA JA_HI; JMP (JA_LO).
    cpu.r.pc = PRIM
    cpu.r.x = target & 0xFF
    cpu.r.a = (target >> 8) & 0xFF
    cpu.r.y = initial_y & 0xFF
    # SEC / CLI / CLD.
    cpu.r.setFlag("C")
    cpu.r.clearFlag("I")
    cpu.r.clearFlag("D")
    # Empty-stack indices used by P_INIT. Payload bytes are not cleared.
    if reset_stack_indices:
        cpu.r.s = 0xFF
        mmu.write(0x10, 0xFE)  # RSP_X

    steps = 0
    reason: Optional[str] = None
    while steps < max_steps:
        pc = cpu.r.pc & 0xFFFF
        if pc == stop_pc:
            reason = "stop_pc"
            break
        if not (code_start <= pc < code_end):
            reason = "out_of_range"
            break
        cpu.step()
        steps += 1
    else:
        reason = "max_steps"

    result = vm_status(cpu, mmu)
    result.update({"primitive": key, "target": target, "start_pc": PRIM,
                   "stop_pc": stop_pc, "steps": steps, "reason": reason,
                   "completed": reason == "stop_pc"})
    return result


STARTP = startp
VM_STATUS = vm_status
