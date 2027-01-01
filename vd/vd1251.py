# -*- coding: cp1251 -*-
"""vd1251.py - прави VD1251.COM от VD.COM (Video Driver 1.2, ATLAS Computing, 1990).

    python vd1251.py VD.COM VD1251.COM

Променя се само:
  - трите шрифта (8x8, 8x14, 8x16): от МИК към CP1251
  - двете клавиатурни таблици: 1 фонетична, 2 БДС - със същите клавиши
  - процедурата за главни и малки букви (2976h), която знаеше кодовете на МИК
  - един ред от надписа при стартиране
"""
import hashlib, sys

ORG = 0x100
FONT = {8: 0x111, 14: 0x920, 16: 0x172F}
TAB1, TAB2, TLEN = 0x2744, 0x27A2, 94
CONV, CLEN = 0x2976, 0x5A
OLD = b'Supports IBM PC/XT/AT, PS/2 on EGA/MCGA/VGA'
NEW = b'Code page 1251. Phonetic and BDS keyboard'.ljust(len(OLD))

# Рамките: код в 1251 -> код в МИК. В 1251 на C0..FF са буквите, затова рамките
# отиват на местата на сръбски, македонски и украински букви и на ¤ ¦.
FRAMES = {
    0x80: 0xC4, 0x81: 0xCD, 0x83: 0xD0, 0x8A: 0xD1, 0x8C: 0xDB, 0x8D: 0xDC, 0x8E: 0xDF,
    0x8F: 0xDD, 0x90: 0xDE, 0x98: 0xFE, 0x9A: 0xDA, 0x9C: 0xC2, 0x9D: 0xC0, 0x9E: 0xC1,
    0x9F: 0xC3, 0xA1: 0xC5, 0xA2: 0xD9, 0xA3: 0xC9, 0xA4: 0xCB, 0xA5: 0xD7, 0xA6: 0xC8,
    0xAA: 0xCA, 0xAF: 0xCC, 0xBD: 0xCE, 0xBE: 0xC6,
    # тези остават на кодовете си от CP437:
    0xB2: 0xD2, 0xB3: 0xD3, 0xB4: 0xD4, 0xBA: 0xC7, 0xBC: 0xD8, 0xBF: 0xCF,
}
# Знаци, които ги има в МИК или в ASCII на друго място
SAME = {0xA0: 0x20, 0xA7: 0xD6, 0xAD: 0x2D, 0xB0: 0xF8, 0xB1: 0xF1, 0xB5: 0xE6, 0xB6: 0x14,
        0xB7: 0xFA, 0xB9: 0xD5, 0x95: 0xF9, 0x82: 0x2C}


def rows(s):
    return [int(r.replace('.', '0').replace('#', '1'), 2) for r in s.split()]


QUOTE = rows('.##..##. .##..##. ..#...#. .#...#..')          # две запетаи
QUOTEL = rows('...#...# ..#...#. .##..##. .##..##.')
ANGL = rows('...#..#. ..#..#.. .#..#... ..#..#.. ...#..#.')
ANGR = rows('.#..#... ..#..#.. ...#..#. ..#..#.. .#..#...')
ANG1L = rows('....#... ...#.... ..#..... ...#.... ....#...')
ANG1R = rows('..#..... ...#.... ....#... ...#.... ..#.....')
TM = rows('####...# .#.##.## .#.#.#.# .#.#...#')
EURO = {8: '..####.. .##..##. ####.... .##..... ####.... .##..##. ..####..',
        0: '..#####. .##...## .##..... ######.. .##..... ######.. .##..... .##...## ..#####.'}
COPY = {8: '.######. #......# #..###.# #.##...# #..###.# #......# .######.',
        0: '.######. #......# #..###.# #.##...# #.##...# #.##...# #..###.# #......# .######.'}
REG = {8: '.######. #......# #.###..# #.#.#..# #.##...# #.#.#..# .######.',
       0: '.######. #......# #.###..# #.#.#..# #.###..# #.##...# #.#.#..# #......# .######.'}
DAG = {8: '...##... .######. ...##... ...##... ...##... ...##...',
       0: '...##... ...##... .######. ...##... ...##... ...##... ...##... ...##... ...##...'}
DDAG = {8: '...##... .######. ...##... ...##... .######. ...##...',
        0: '...##... ...##... .######. ...##... ...##... ...##... .######. ...##... ...##...'}
PERMIL = {8: '##...... ##..#... ...#.... ..#..... .#.##.## #..##.##',
          0: '##...... ##...#.. ....#... ...#.... ..#..... .#...... #..##.## ...##.##'}


def font(old, h):
    """Шрифт 256 x h: МИК -> 1251"""
    g = lambda c: list(old[c * h:c * h + h])
    empty = [0] * h
    new = {c: g(c) for c in range(128)}
    for c in range(0x80, 0xC0):                   # буквите
        new[c + 0x40] = g(c)
    for t in (FRAMES, SAME):
        for c, m in t.items():
            new[c] = g(m)
    top = lambda r: next(i for i, x in enumerate(r) if x)
    bot = lambda r: h - 1 - top(r[::-1])

    def at(y, rr):
        r = empty[:]
        for i, x in enumerate(rr):
            r[y + i] = x
        return r
    cap, base = top(g(0x45)), bot(g(0x45))        # височина на главната буква
    dash = top(g(0x2D))
    low = top(g(0xA5))                            # малко е
    mid = (cap + base + 1) // 2
    # ё, Ё
    r = g(0xA5)
    r[max(low - 2, 0)] = 0x66
    new[0xB8] = r
    if cap >= 2:
        r = g(0x85)
        r[cap - 2] = 0x66
    else:                                         # 8x8: няма място отгоре
        e = g(0x85)
        r = [0x66, 0, e[0], e[1], e[3], e[5], e[6], 0]
    new[0xA8] = r
    # кавички
    new[0x84] = at(min(base - 1, h - 4), QUOTE)
    new[0x94] = at(cap, QUOTE)
    new[0x93] = at(cap, QUOTEL)
    new[0x91] = at(cap, rows('....#... ...#.... ..##.... ..##....'))
    new[0x92] = at(cap, rows('..##.... ..##.... ...#.... ..#.....'))
    new[0xAB], new[0xBB] = at(mid - 2, ANGL), at(mid - 2, ANGR)
    new[0x8B], new[0x9B] = at(mid - 2, ANG1L), at(mid - 2, ANG1R)
    # тирета и многоточие
    new[0x96] = at(dash, [0x7E])
    new[0x97] = at(dash, [0xFF])
    new[0x85] = [0xDB if x else 0 for x in g(0x2E)]
    k = 8 if h == 8 else 0
    for c, d in ((0x88, EURO), (0xA9, COPY), (0xAE, REG), (0x86, DAG), (0x87, DDAG), (0x89, PERMIL)):
        new[c] = at(cap, rows(d[k]))
    new[0x99] = at(cap, TM)
    new[0xAC] = at(dash, rows('.######. .....##. .....##.'))
    assert sorted(new) == list(range(256)), [hex(c) for c in range(256) if c not in new]
    return bytes(x for c in range(256) for x in new[c])


def key(c):
    """Знак в клавиатурна таблица: МИК -> 1251"""
    return c + 0x40 if 0x80 <= c < 0xC0 else {0xD5: 0xB9, 0xD6: 0xA7}.get(c, c)


# Новата процедура 2976h (кодът й е в VD1251.TXT): буквите са C0..DF / E0..FF;
# на E0h ("а") и F0h ("р") скан кодът става 0, иначе BIOS ги взема за клавиши
CODE = bytes.fromhex('065331db8ec3268a1e1704f6c3407402fec7f6c303740380f70184ff750c'
                     '3cc0720e3cdf770a0420eb063ce072022c203ce074043cf0750230e45b07'
                     'c39090909090909090909090909090909090909090909090909090909090')


def main():
    src, dst = sys.argv[1:3]
    b = bytearray(open(src, 'rb').read())
    if hashlib.md5(b).hexdigest() != 'c526e43da6944c1fdc032345fb237573':
        sys.exit('Това не е познатата версия на VD.COM')
    for h, a in FONT.items():
        a -= ORG
        b[a:a + 256 * h] = font(bytes(b[a:a + 256 * h]), h)
    for a in (TAB1, TAB2):
        a -= ORG
        b[a:a + TLEN] = bytes(map(key, b[a:a + TLEN]))
    assert len(CODE) == CLEN
    b[CONV - ORG:CONV - ORG + CLEN] = CODE
    assert b.count(OLD) == 1
    b = b.replace(OLD, NEW)
    open(dst, 'wb').write(b)


if __name__ == '__main__':
    main()
