import std;
import template_scaffold from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pkg_ok in 2 {
        for dup in 2 {
            for trav in 2 {
                for abs_p in 2 {
                    let pkg = if pkg_ok == 1 { "app" } else { "../app" };
                    var spec = str("{pkg}.k\n");
                    if dup == 1 { spec.append("app.k\n"); }
                    if trav == 1 { spec.append("../leak.k\n"); }
                    if abs_p == 1 { spec.append("/etc/x\n"); }
                    let expected = pkg_ok == 1 && dup == 0 && trav == 0 && abs_p == 0;
                    var tree = template_scaffold::ScaffoldTree { .. };
                    let rc = template_scaffold::create_tree(spec[..], pkg, tree);
                    let actual = rc == 0;
                    let post = if expected {
                        tree.count == 1 && tree.paths[0][..] == "app.k"
                    } else {
                        tree.count == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }

    // Exercise is_safe_path, add_path, has_path, clear_tree
    var t2 = template_scaffold::ScaffoldTree { .. };
    let safe_ok = template_scaffold::is_safe_path("a/b.k") && !template_scaffold::is_safe_path("../b.k");
    law(idx, true, safe_ok, safe_ok);
    idx += 1;

    let rc_add = template_scaffold::add_path(t2, "a/b.k");
    let has_ab = template_scaffold::has_path(t2, "a/b.k");
    law(idx, true, rc_add == 0 && has_ab, t2.count == 1);
    idx += 1;

    template_scaffold::clear_tree(t2);
    law(idx, true, t2.count == 0 && !template_scaffold::has_path(t2, "a/b.k"), true);
}
