from pathlib import Path
from py65emu.cpu import CPU
from py65emu.mmu import MMU
from startp import load_symbols_from_listing, STARTP

HERE = Path(__file__).resolve().parent
IMAGE = HERE.parent / "files" / "65TOKEN(2).bin"
LISTING = HERE.parent / "files" / "65TOKEN(1).lst"

# 64 KiB writable memory: the trampoline patches its JMP operand at $0873/$0874.
mmu = MMU([(0x0000, 0x10000)])
for offset, byte in enumerate(IMAGE.read_bytes()):
    mmu.write(0x0800 + offset, byte)

symbols = load_symbols_from_listing(LISTING)
cpu = CPU(mmu, 0x086A)
result = STARTP(cpu, "INIT", symbols, mmu=mmu)
print("STARTP INIT")
print(f"target=${result['target']:04X}")
print(f"steps={result['steps']} reason={result['reason']} completed={result['completed']}")
print("CPU:", result["CPU"])
print("VM:", result["VM"])
