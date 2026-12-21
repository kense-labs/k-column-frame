namespace column_frame_core;

import std;

inline fn col_width(dtype: i64) -> i64 {
    if dtype == 1 { return 8; }
    if dtype == 2 { return 4; }
    return 1;
}
