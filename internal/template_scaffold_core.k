namespace template_scaffold_core;

import std;

inline fn find_pkg_placeholder(s: const u8[:]) -> i64 {
    // Search for "{pkg}" (123, 112, 107, 103, 125)
    let n = s.len;
    if n < 5 { return -1; }
    var i: i64 = 0;
    while i + 5 <= n {
        if s[i] == 123 && s[i + 1] == 112 && s[i + 2] == 107 && s[i + 3] == 103 && s[i + 4] == 125 {
            return i;
        }
        i += 1;
    }
    return -1;
}

inline fn safe_rel(p: const u8[:]) -> bool {
    let n = p.len;
    if n == 0 || n > 47 || p[0] == 47 || p[0] == 92 {
        return false;
    }
    var i: i64 = 0;
    while i + 1 < n {
        if p[i] == 46 && p[i + 1] == 46 {
            return false;
        }
        i += 1;
    }
    return true;
}

inline fn is_space(b: u8) -> bool {
    return b == 32 || b == 9 || b == 13 || b == 10;
}

inline fn trim_ascii(s: const u8[:]) -> const u8[:] {
    var lo: i64 = 0;
    var hi: i64 = s.len;
    while lo < hi && is_space(s[lo]) { lo += 1; }
    while hi > lo && is_space(s[hi - 1]) { hi -= 1; }
    return s[lo..hi];
}
