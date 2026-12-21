namespace template_scaffold;

import std;
import .internal.template_scaffold_core;

struct ScaffoldTree {
    paths: u8[..47][16] = [""; 16],
    count: i64          = 0,
}

fn scaffold_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_path"; }
    if rc == 2 { return "duplicate_path_conflict"; }
    return "capacity_exceeded";
}

fn create_tree(spec: const u8[:], pkg_name: const u8[:], out: ScaffoldTree&) -> i64 {
    var next = ScaffoldTree { .. };
    if !template_scaffold_core::safe_rel(pkg_name) {
        return 1;
    }
    for raw in split(spec, '\n') {
        let line = trim(raw);
        if line.len == 0 {
            continue;
        }
        var rendered = str("");
        let pos = template_scaffold_core::_k_find(line, "{pkg}");
        if pos >= 0 {
            rendered.append(template_scaffold_core::_k_sub(line, 0, pos));
            rendered.append(pkg_name);
            rendered.append(template_scaffold_core::_k_sub(line, pos + 5, line.len));
        } else {
            rendered.append(line);
        }
        if !template_scaffold_core::safe_rel(rendered[..]) {
            return 1;
        }
        var dup = false;
        for i in next.count {
            if next.paths[i][..] == rendered[..] {
                dup = true;
                break;
            }
        }
        if dup {
            return 2;
        }
        if next.count >= 16 {
            return 3;
        }
        next.paths[next.count] = rendered[..];
        next.count += 1;
    }
    out = next;
    return 0;
}
