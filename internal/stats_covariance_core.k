namespace stats_covariance_core;

import std;

fn col_mean(data: const f64[:], n: i64, d: i64, col: i64) -> f64 {
    var s = 0.0;
    for i in 0..n { s += data[i * d + col]; }
    return s / (n * 1.0);
}
