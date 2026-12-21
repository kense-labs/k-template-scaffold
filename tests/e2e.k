import std;
import template_scaffold from "..";

fn main() {
    var tree = template_scaffold::ScaffoldTree { .. };
    assert(template_scaffold::create_tree("{pkg}.k\ntests/e2e.k\nREADME.md", "demo", tree) == 0);
    assert(tree.count == 3 && tree.paths[0][..] == "demo.k" && tree.paths[1][..] == "tests/e2e.k");

    // New APIs: is_safe_path, has_path, add_path, clear_tree
    assert(template_scaffold::is_safe_path("src/main.k"));
    assert(!template_scaffold::is_safe_path("../evil.k"));
    assert(template_scaffold::has_path(tree, "demo.k"));
    assert(!template_scaffold::has_path(tree, "missing.k"));
    assert(template_scaffold::add_path(tree, "CHANGELOG.md") == 0 && tree.count == 4);
    assert(template_scaffold::add_path(tree, "demo.k") == 2);
    assert(template_scaffold::add_path(tree, "/abs") == 1);

    // Duplicate path rejected
    let rc_d = template_scaffold::create_tree("{pkg}.k\ndemo.k", "demo", tree);
    assert(rc_d == 2 && template_scaffold::scaffold_diagnostic(rc_d) == "duplicate_path_conflict");
    assert(tree.count == 4);

    template_scaffold::clear_tree(tree);
    assert(tree.count == 0 && !template_scaffold::has_path(tree, "demo.k"));

    // Unsafe pkg_name, blank line, unsafe rendered path, capacity exceeded & diagnostic
    assert(template_scaffold::create_tree("a.k", "/abs", tree) == 1);
    assert(template_scaffold::create_tree("\n../evil.k", "demo", tree) == 1);
    assert(template_scaffold::create_tree("f0\nf1\nf2\nf3\nf4\nf5\nf6\nf7\nf8\nf9\nf10\nf11\nf12\nf13\nf14\nf15\nf16", "demo", tree) == 3);
    assert(template_scaffold::scaffold_diagnostic(3) == "capacity_exceeded");
    print("E2E OK");
}
