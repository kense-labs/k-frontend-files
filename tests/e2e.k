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
    assert(frontend_files::files_diagnostic(0) == "ok");
    assert(frontend_files::files_diagnostic(1) == "no_file_selected_or_invalid");
    assert(frontend_files::files_diagnostic(2) == "multiple_files_not_allowed");
    assert(frontend_files::files_diagnostic(3) == "upload_size_limit_exceeded");
    assert(frontend_files::files_diagnostic(99) == "unknown_error");
    let cov_r_1 = frontend_files::choose_file(true, 0, 2048, 4096);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
