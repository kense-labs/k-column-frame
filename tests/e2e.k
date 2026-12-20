import std;
import column_frame from "..";

fn main() {
    var df = column_frame::DataFrame { ncols: 3, nrows: 10, dtypes: [1, 2, 3, 1, 1, 1, 1, 1] };
    let pick: i64[2] = [0, 2];
    let r = column_frame::select_columns(df, pick[..], 2);
    assert(r.ok && r.selected == 2 && r.width_bytes == 9);

    let dup: i64[2] = [1, 1];
    let bad = column_frame::select_columns(df, dup[..], 2);
    assert(!bad.ok && bad.rc == 2);
    assert(column_frame::frame_diagnostic(bad.rc) == "duplicate column in projection");
    // edge coverage
    let e_k = column_frame::select_columns(df, pick[..], 0);
    assert(!e_k.ok && e_k.rc == 1 && column_frame::frame_diagnostic(e_k.rc) == "column index out of bounds");
    let oob: i64[1] = [9];
    let e_oob = column_frame::select_columns(df, oob[..], 1);
    assert(!e_oob.ok && e_oob.rc == 1);
    print("E2E OK");
}
