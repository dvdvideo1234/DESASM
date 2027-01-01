# -*- coding: cp1251 -*-
"""tpx1251.py - копие на TPX.EXE, което рисува рамките с кодовете на VD1251.

    python tpx1251.py TPX.EXE TPX1251.EXE

Сменят се само знаците на рамки, плъзгачи и сенки; размерът на файла е същият.
Работи с TPX.EXE на Turbo Pascal 7.0 (474311 байта).
"""
import sys

# CP437 -> VD1251 (еднаквите ги няма)
M = {0xC4: 0x80, 0xCD: 0x81, 0xB0: 0x83, 0xB1: 0x8A, 0xDB: 0x8C, 0xDC: 0x8D, 0xDF: 0x8E, 0xDD: 0x8F,
     0xDE: 0x90, 0xFE: 0x98, 0xDA: 0x9A, 0xC2: 0x9C, 0xC0: 0x9D, 0xC1: 0x9E, 0xC3: 0x9F, 0xC5: 0xA1,
     0xD9: 0xA2, 0xC9: 0xA3, 0xBB: 0xA5, 0xC8: 0xA6,
     0xC7: 0xAF, 0xB6: 0xBE, 0xCF: 0xAA, 0xD1: 0xA4}      # смесени ъгли -> двойни
H = bytes.fromhex
# низове: сменя се всеки знак;  (низ, колко пъти го има)
TEXT = [(H('202020c020b3dac320d9c4c1bfb4c2c5202020c820bac9c720bccdcfbbb6d120'), 1),  # прозорци
        (H('20dac4bf2020c0c4d92020b320b32020c3c4b420'), 1),                          # менюта
        (H('1e1fb1feb2'), 14), (H('1110b1feb2'), 16),                                # плъзгачи
        (b'[~\xfe~]', 1), (b'~\xc4\xd9~', 1), (b'\xde~\x19~\xdd', 1)]                # копчета
# код: (команди, място на знака в тях)
CODE = [('c646fec4eb', 3), ('c646fecd8d', 3), ('c646fecdeb', 3), ('c646fec48d', 3),  # ред:колона
        ('c683eafedceb', 4), ('c683eafedbc6', 4), ('c646fbdfc7', 3),                 # сянка на бутон
        ('6adb8a86f6fe50', 1), ('576ab0b872', 2)]                                    # цветове, фон


def main():
    b = bytearray(open(sys.argv[1], 'rb').read())
    for p, want in TEXT:
        if b.count(p) != want:
            sys.exit('Това не е познатата версия на TPX.EXE')
        b = b.replace(p, bytes(M.get(c, c) for c in p))
    for h, k in CODE:
        p = H(h)
        if b.count(p) != 1:
            sys.exit('Това не е познатата версия на TPX.EXE')
        b[b.find(p) + k] = M[p[k]]
    open(sys.argv[2], 'wb').write(b)


if __name__ == '__main__':
    main()
