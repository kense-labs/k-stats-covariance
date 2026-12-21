namespace stats_covariance_core;

import std;

inline fn col_mean(data: const f64[:], n: i64, d: i64, col: i64) -> f64 {
    var s = 0.0;
    for i in 0..n {
        let k = i * d + col;
        s += if k >= 0 && k < data.len { data[k] } else { 0.0 };
    }
    return s / (n * 1.0);
}
