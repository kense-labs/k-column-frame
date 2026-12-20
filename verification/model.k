import std;
import column_frame from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var df = column_frame::DataFrame { ncols: 3, nrows: 5, dtypes: [1, 2, 3, 1, 1, 1, 1, 1] };
    var idx: i64 = 0;
    for c0 in 0..4 {
        for c1 in 0..4 {
            for k in 1..3 {
                let cols: i64[2] = [c0, c1];
                let ok0 = c0 < 3;
                let ok1 = k == 1 || (c1 < 3 && c1 != c0);
                let exp = ok0 && ok1;
                let w0 = if c0 == 0 { 8 } else if c0 == 1 { 4 } else { 1 };
                let w1 = if c1 == 0 { 8 } else if c1 == 1 { 4 } else { 1 };
                let ww = if k == 1 { w0 } else { w0 + w1 };
                let r = column_frame::select_columns(df, cols[..], k);
                let post = if exp { r.rc == 0 && r.selected == k && r.width_bytes == ww } else { r.rc > 0 && r.selected == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
