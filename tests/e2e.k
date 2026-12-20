import std;
import math;
import ml_forest from "..";

fn main() {
    let p = [1, 2, 1, 0, 1];
    let w = [1.0, 1.0, 1.0, 1.0, 1.0];
    let r = ml_forest::vote(p[..], w[..], 3);
    assert(r.ok && r.winner == 1 && abs(r.confidence - 0.6) < 1.0e-12);

    let bad_p = [0, 3];
    let bad_w = [1.0, 1.0];
    let bad = ml_forest::vote(bad_p[..], bad_w[..], 3);
    assert(!bad.ok && bad.rc == 2);
    assert(ml_forest::forest_diagnostic(bad.rc) == "out-of-range class prediction or non-positive weight");

    let b1 = ml_forest::vote(p[..], w[..], 1);
    assert(!b1.ok && b1.rc == 1);
    assert(ml_forest::forest_diagnostic(0) == "ok");
    assert(ml_forest::forest_diagnostic(1) == "invalid tree count or class count");
    print("E2E OK");
}
