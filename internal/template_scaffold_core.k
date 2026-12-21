namespace template_scaffold_core;

import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn _k_find2(s: const u8[:], c0: u8, c1: u8) -> i64 {
    var i: i64 = 0;
    while i + 1 < s.len { if s[i] == c0 && s[i + 1] == c1 { return i; } i += 1; }
    return -1;
}

inline fn _k_find(s: const u8[:], n: const u8[:]) -> i64 {
    if n.len == 0 { return 0; }
    var i: i64 = 0;
    while i + n.len <= s.len {
        var ok = true;
        for j in n.len { if _k_at(s[..], i + j) != _k_at(n[..], j) { ok = false; break; } }
        if ok { return i; }
        i += 1;
    }
    return -1;
}
inline fn safe_rel(p: const u8[:]) -> bool {
    if p.len == 0 || p.len > 47 || p[0] == 47 || p[0] == 92 {
        return false;
    }
    return _k_find2(p, 46, 46) < 0;
}
