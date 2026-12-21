namespace etl_batch;

import std;
import .internal.etl_batch_core;

struct BatchCoord {
    max_batch:      i64 = 4,
    checkpoint:     i64 = 0,
    committed_rows: i64 = 0,
}

struct CommitOutcome {
    ok:         bool = false,
    rc:         i64  = 0,
    checkpoint: i64  = 0,
    committed:  i64  = 0,
}

inline fn batch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "batch size empty or exceeds max_batch"; }
    return "invalid record in batch; checkpoint unchanged";
}

inline fn commit_batch(coord: BatchCoord&, vals: const i64[:], rows: i64) -> CommitOutcome {
    if rows <= 0 || rows > coord.max_batch || rows > vals.len {
        return CommitOutcome { ok: false, rc: 1, checkpoint: coord.checkpoint, committed: 0 };
    }
    if !etl_batch_core::all_nonneg(vals, rows) {
        return CommitOutcome { ok: false, rc: 2, checkpoint: coord.checkpoint, committed: 0 };
    }
    coord.checkpoint += 1;
    coord.committed_rows += rows;
    return CommitOutcome { ok: true, rc: 0, checkpoint: coord.checkpoint, committed: rows };
}
