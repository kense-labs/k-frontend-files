import std;
import frontend_files from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mul in 0..2 {
        for fc in 0..4 {
            for sz_i in 0..4 {
                let sz = if sz_i == 0 { -1 } else if sz_i == 1 { 0 } else if sz_i == 2 { 500 } else { 2000 };
                let exp = fc >= 1 && sz >= 0 && sz <= 1000 && (mul == 1 || fc == 1);
                let r = frontend_files::choose_file(mul == 1, fc, sz, 1000);
                let post = if exp {
                    r.rc == 0 && r.accepted_files == fc
                } else {
                    r.rc > 0 && r.accepted_files == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
