namespace ml_forest;

import std;
import .internal.ml_forest_core;

struct VoteResult {
    ok:         bool = false,
    rc:         i64  = 0,
    winner:     i64  = 0,
    confidence: f64  = 0.0,
    trees:      i64  = 0,
}

inline fn forest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid tree count or class count"; }
    return "out-of-range class prediction or non-positive weight";
}

inline fn vote(preds: const i64[:], weights: const f64[:], num_classes: i64) -> VoteResult {
    let t = preds.len;
    if t < 1 || weights.len != t || num_classes < 2 || num_classes > 8 {
        return VoteResult { ok: false, rc: 1, .. };
    }
    var totals: f64[8] = [0.0; 8];
    var wsum = 0.0;
    for i in 0..t {
        if preds[i] < 0 || preds[i] >= num_classes || weights[i] <= 0.0 {
            return VoteResult { ok: false, rc: 2, .. };
        }
        totals[preds[i] & 7] += weights[i];
        wsum += weights[i];
    }
    let win = ml_forest_core::argmax_f64(totals[..], num_classes);
    return VoteResult { ok: true, rc: 0, winner: win, confidence: totals[win] / wsum, trees: t };
}
