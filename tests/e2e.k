import std;
import frontend_files from "..";

fn main() {
    let r = frontend_files::choose_file(true, 3, 2048, 4096);
    assert(r.ok && r.accepted_files == 3);

    let single = frontend_files::choose_file(false, 2, 100, 4096);
    assert(!single.ok && single.rc == 2);
    assert(frontend_files::files_diagnostic(single.rc) == "multiple_files_not_allowed");

    let big = frontend_files::choose_file(true, 1, 5000, 4096);
    assert(!big.ok && big.rc == 3);
    print("E2E OK");
}
