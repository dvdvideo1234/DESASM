#!/usr/bin/env python3
"""V56502 (Micro-Forth VM) под py65.   pip install py65
Употреба:  python run65.py 65TOKEN_1.bin
Прихваща: $F000 = BEMIT (Y = знак), $F004 = BKEY (връща Y = знак, A <> 0).
Ctrl-C (в четенето на клавиш) = изход. BRK ($00) = спира и показва PC.
"""
import sys
from py65.devices.mpu6502 import MPU

BIN = sys.argv[1] if len(sys.argv) > 1 else "65TOKEN_1.bin"
BASE = 0x0800      # ORG
P_INIT = 0x1020    # адрес на P_INIT (виж jmp в $0800); сменя се при прекомпилиране

try:                                   # Windows
    import msvcrt

    def readkey():
        while True:
            c = msvcrt.getwch()
            if c in ("\x00", "\xe0"):  # функционални клавиши - пропускаме
                msvcrt.getwch()
                continue
            return c
except ImportError:                    # Linux / macOS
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
data = open(BIN, "rb").read()
mpu.memory[BASE:BASE + len(data)] = list(data)
mpu.pc = BASE


def rts():
    s = mpu.sp
    lo = mpu.memory[0x100 + ((s + 1) & 0xFF)]
    hi = mpu.memory[0x100 + ((s + 2) & 0xFF)]
    mpu.sp = (s + 2) & 0xFF
    mpu.pc = ((hi << 8) | lo) + 1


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
    elif mpu.memory[pc] == 0x00:           # BRK = вероятно изпълнение на данни
        out("\n[BRK на $%04X, SP=$%02X]\n" % (pc, mpu.sp))
        break
    else:
        if pc == P_INIT:
            out("\n[INIT]\n")               # старт и всеки ABORT
        mpu.step()
