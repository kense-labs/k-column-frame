namespace column_frame;

import std;
import .internal.column_frame_core;

struct DataFrame {
    ncols:  i64    = 0,
    nrows:  i64    = 0,
    dtypes: i64[8] = [1; 8],
}

struct Projection {
    ok:          bool = false,
    rc:          i64  = 0,
    selected:    i64  = 0,
    width_bytes: i64  = 0,
}

fn frame_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "column index out of bounds"; }
    return "duplicate column in projection";
}

fn select_columns(df: DataFrame&, cols: const i64[:], k: i64) -> Projection {
    if df.ncols <= 0 || df.ncols > 8 || k <= 0 || k > cols.len {
        return Projection { ok: false, rc: 1, selected: 0, width_bytes: 0 };
    }
    var seen:  bool[8] = [false; 8];
    var width: i64     = 0;
    for i in 0..k {
        let c = cols[i];
        if c < 0 || c >= df.ncols {
            return Projection { ok: false, rc: 1, selected: 0, width_bytes: 0 };
        }
        if seen[c] { return Projection { ok: false, rc: 2, selected: 0, width_bytes: 0 }; }
        seen[(c) & 7] = true;
        width += column_frame_core::col_width(df.dtypes[(c) & 7]);
    }
    return Projection { ok: true, rc: 0, selected: k, width_bytes: width };
}
