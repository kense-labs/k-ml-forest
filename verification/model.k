import std;
import ml_forest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for c in -1..5 {
        for w_ok in 0..2 {
            let p = [0, c, 0];
            let w = [1.0, if w_ok == 1 { 2.0 } else { 0.0 }, 1.0];
            let res = ml_forest::vote(p[..], w[..], 3);
            let expected = c >= 0 && c < 3 && w_ok == 1;
            let post = if expected {
                res.rc == 0 && res.winner == 0 && res.confidence >= 0.5 && res.confidence <= 1.0
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
