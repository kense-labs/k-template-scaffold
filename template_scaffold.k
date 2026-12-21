namespace template_scaffold;

import std;
import .internal.template_scaffold_core;

struct ScaffoldTree {
    paths: u8[..47][16] = [""; 16],
    count: i64          = 0,
}

inline fn scaffold_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_path"; }
    if rc == 2 { return "duplicate_path_conflict"; }
    return "capacity_exceeded";
}

inline fn is_safe_path(p: const u8[:]) -> bool {
    return template_scaffold_core::safe_rel(p);
}

inline fn clear_tree(tree: ScaffoldTree&) {
    tree.count = 0;
}

inline fn has_path(tree: ScaffoldTree&, path: const u8[:]) -> bool {
    for i in tree.count {
        if tree.paths[i & 15][..] == path {
            return true;
        }
    }
    return false;
}

inline fn add_path(tree: ScaffoldTree&, path: const u8[:]) -> i64 {
    if !template_scaffold_core::safe_rel(path) {
        return 1;
    }
    if has_path(tree, path) {
        return 2;
    }
    if tree.count >= 16 {
        return 3;
    }
    tree.paths[tree.count & 15] = path;
    tree.count += 1;
    return 0;
}

fn create_tree(spec: const u8[:], pkg_name: const u8[:], out: ScaffoldTree&) -> i64 {
    if !template_scaffold_core::safe_rel(pkg_name) {
        return 1;
    }
    var next = ScaffoldTree { .. };
    let slen = spec.len;
    var start: i64 = 0;
    while start <= slen {
        var end = start;
        while end < slen && spec[end] != 10 {
            end += 1;
        }
        let line = template_scaffold_core::trim_ascii(spec[start..end]);
        start = end + 1;
        if line.len == 0 {
            continue;
        }
        var rendered: u8[..47] = "";
        let pos = template_scaffold_core::find_pkg_placeholder(line);
        if pos >= 0 {
            let total_len = line.len - 5 + pkg_name.len;
            if total_len > 47 {
                return 1;
            }
            rendered.append(line[0..pos]);
            rendered.append(pkg_name);
            rendered.append(line[(pos + 5)..line.len]);
        } else {
            if line.len > 47 {
                return 1;
            }
            rendered = line;
        }
        let rc = add_path(next, rendered[..]);
        if rc != 0 {
            return rc;
        }
    }
    out = next;
    return 0;
}
