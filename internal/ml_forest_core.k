namespace ml_forest_core;

import std;

inline fn argmax_f64(scores: const f64[:], k: i64) -> i64 {
    var best: i64 = 0;
    for i in 1..k {
        if scores[i] > scores[best] { best = i; }
    }
    return best;
}
