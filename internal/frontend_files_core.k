namespace frontend_files_core;

inline fn total_within(total_bytes: i64, max_bytes: i64) -> bool {
    return total_bytes >= 0 && total_bytes <= max_bytes;
}
