namespace frontend_files;

import std;
import .internal.frontend_files_core;

struct FileSelectResult {
    ok:             bool = false,
    rc:             i64  = 0,
    accepted_files: i64  = 0,
}

inline fn files_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "no_file_selected_or_invalid"; }
    if rc == 2 { return "multiple_files_not_allowed"; }
    if rc == 3 { return "upload_size_limit_exceeded"; }
    return "unknown_error";
}

inline fn choose_file(multiple: bool, file_count: i64, total_bytes: i64, max_bytes: i64) -> FileSelectResult {
    if file_count <= 0 || max_bytes <= 0 || total_bytes < 0 {
        return FileSelectResult { ok: false, rc: 1, .. };
    }
    if !multiple && file_count > 1 {
        return FileSelectResult { ok: false, rc: 2, .. };
    }
    if !frontend_files_core::total_within(total_bytes, max_bytes) {
        return FileSelectResult { ok: false, rc: 3, .. };
    }
    return FileSelectResult { ok: true, rc: 0, accepted_files: file_count };
}
