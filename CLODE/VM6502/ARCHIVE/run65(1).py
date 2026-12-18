#!/usr/bin/env python3
"""V56502 (Micro-Forth VM) под py65.   pip install py65
Употреба:  py run65.py 65TOKEN.bin
Прихваща: $F000 = BEMIT (Y = знак), $F004 = BKEY (връща Y = знак, A <> 0).
След всеки изпълнен ред (когато VM-ът стигне до _MAIN) показва последните 3
елемента на двата стека: D = данни (хардуерен стек), R = връщания ($80..$FF).
Най-десният елемент е върхът (TOS). Ctrl-C (при четене на клавиш) = изход.
BRK ($00) = спира и показва PC.
"""
import sys
from py65.devices.mpu6502 import MPU

BIN = sys.argv[1] if len(sys.argv) > 1 else "65TOKEN.bin"
BASE = 0x0800                              # ORG
RSP_X, PC_LO, PC_HI, PCY = 0x10, 0x11, 0x12, 0x19   # ZP променливи на VM-а

try:                                       # Windows
    import msvcrt

    def readkey():
        while True:
            c = msvcrt.getwch()
            if c in ("\x00", "\xe0"):      # функционални клавиши - пропускаме
                msvcrt.getwch()
                continue
            return c
except ImportError:                        # Linux / macOS
    import termios
    import tty

    def readkey():
        fd = sys.stdin.fileno()
        old = termios.tcgetattr(fd)
        try:
            tty.setraw(fd)
            return sys.stdin.read(1)
        finally:
            termios.tcsetattr(fd, termios.TCSADRAIN, old)


def out(s):
    sys.stdout.write(s)
    sys.stdout.flush()


mpu = MPU()
mem = mpu.memory
data = open(BIN, "rb").read()
mem[BASE:BASE + len(data)] = list(data)
mpu.pc = BASE

# Адресите се вадят от самия бинарен файл (не се сменят ръчно при прекомпилиране):
P_INIT = mem[BASE + 1] | (mem[BASE + 2] << 8)       # jmp P_INIT в $0800
MAIN = P_INIT + 18      # _MAIN: 11 B код + JSR(3) + dw N_LPAR + dw N_DEC
NEX1 = BASE + data.find(bytes([0xA4, PCY, 0xB1, PC_LO])) + 2   # ldy PCY; NEX1: lda (PC_LO),y


def rts():
    s = mpu.sp
    lo = mem[0x100 + ((s + 1) & 0xFF)]
    hi = mem[0x100 + ((s + 2) & 0xFF)]
    mpu.sp = (s + 2) & 0xFF
    mpu.pc = ((hi << 8) | lo) + 1


def fmt(w):
    return "%d($%04X)" % (w - 65536 if w > 32767 else w, w)


def show_stacks():
    sp = mpu.sp
    dd = max(0, (0xFF - sp) // 2)                      # дълбочина на данните
    ds = [mem[0x101 + sp + 2 * i] | (mem[0x102 + sp + 2 * i] << 8)
          for i in range(min(3, dd))]
    rsp = mem[RSP_X]
    rd = ((254 - rsp) // 2) % 64                       # кръгов стек $80..$FF
    rs = []
    for i in range(min(3, rd)):
        a = 128 + ((rsp - 128 + 2 * i) % 128)
        rs.append(mem[a] | (mem[a + 1] << 8))
    out("D(%d): %s    R(%d): %s\r\n" % (
        dd, " ".join(fmt(w) for w in reversed(ds)) or "-",
        rd, " ".join("$%04X" % w for w in reversed(rs)) or "-"))


while True:
    pc = mpu.pc
    if pc == 0xF000:                       # BEMIT
        out("\r\n" if mpu.y == 13 else chr(mpu.y))
        rts()
    elif pc == 0xF004:                     # BKEY (блокиращ)
        c = readkey()
        if c == "\x03":
            out("\n[изход]\n")
            break
        code = 13 if c in ("\r", "\n") else 8 if c in ("\x7f", "\x08") else ord(c) & 0xFF
        if code == 13:
            out("\r\n")                    # ехо на Enter (програмата не го праща)
        mpu.y, mpu.a = code, 1
        rts()
    elif mem[pc] == 0x00:                  # BRK = вероятно изпълнение на данни
        out("\n[BRK на $%04X, SP=$%02X]\n" % (pc, mpu.sp))
        break
    else:
        if pc == NEX1 and ((mem[PC_HI] << 8) | mpu.y) == MAIN:
            show_stacks()                  # ред приключи, преди следващия ACCEPT
        if pc == P_INIT:
            out("\n[INIT]\n")               # старт и всеки ABORT
        mpu.step()
