import std;
import etl_batch from "..";

fn main() {
    var c = etl_batch::BatchCoord { max_batch: 3, .. };
    let ok_v: i64[3] = [1, 2, 3];
    let r = etl_batch::commit_batch(c, ok_v[..], 3);
    assert(r.ok && r.checkpoint == 1 && c.committed_rows == 3);

    let bad_v: i64[2] = [1, -5];
    let bad = etl_batch::commit_batch(c, bad_v[..], 2);
    assert(!bad.ok && bad.rc == 2 && c.checkpoint == 1 && c.committed_rows == 3);
    assert(etl_batch::batch_diagnostic(bad.rc) == "invalid record in batch; checkpoint unchanged");
    // edge coverage
    let inv = etl_batch::commit_batch(c, ok_v[..], 0);
    assert(!inv.ok && inv.rc == 1 && etl_batch::batch_diagnostic(inv.rc) == "batch size empty or exceeds max_batch");
    print("E2E OK");
}
