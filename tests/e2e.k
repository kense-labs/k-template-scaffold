import std;
import template_scaffold from "..";

fn main() {
    var tree = template_scaffold::ScaffoldTree { .. };
    assert(template_scaffold::create_tree("{pkg}.k\ntests/e2e.k\nREADME.md", "demo", tree) == 0);
    assert(tree.count == 3 && tree.paths[0][..] == "demo.k" && tree.paths[1][..] == "tests/e2e.k");

    // Duplicate path rejected
    let rc_d = template_scaffold::create_tree("{pkg}.k\ndemo.k", "demo", tree);
    assert(rc_d == 2 && template_scaffold::scaffold_diagnostic(rc_d) == "duplicate_path_conflict");
    assert(tree.count == 3);
    print("E2E OK");
}
