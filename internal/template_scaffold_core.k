namespace template_scaffold_core;

import std;

fn safe_rel(p: const u8[:]) -> bool {
    if p.len == 0 || p.len > 47 || p[0] == 47 || p[0] == 92 {
        return false;
    }
    return find(p, "..") < 0;
}
