import std;
import etl_batch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mb in 2..4 {
        for rows in 0..5 {
            for neg in 0..2 {
                var c = etl_batch::BatchCoord { max_batch: mb, checkpoint: 5, committed_rows: 10 };
                let vs: i64[4] = [1, if neg == 1 { -1 } else { 2 }, 3, 4];
                let has_neg = neg == 1 && rows >= 2;
                let exp = rows > 0 && rows <= mb && !has_neg;
                let r = etl_batch::commit_batch(c, vs[..], rows);
                let post = if exp {
                    r.rc == 0 && c.checkpoint == 6 && c.committed_rows == (10 + rows)
                } else {
                    r.rc > 0 && c.checkpoint == 5 && c.committed_rows == 10
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
