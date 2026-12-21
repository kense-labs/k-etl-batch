namespace etl_batch_core;

import std;

inline fn all_nonneg(vals: const i64[:], n: i64) -> bool {
    for i in 0..n {
        if vals[i] < 0 { return false; }
    }
    return true;
}
