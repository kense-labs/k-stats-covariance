namespace stats_covariance;

import std;
import .internal.stats_covariance_core;

struct CovMatrix {
    ok:      bool    = false,
    rc:      i64     = 0,
    dims:    i64     = 0,
    samples: i64     = 0,
    cov:     f64[16] = [0.0; 16],
}

fn covariance_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid dimensions or insufficient degrees of freedom"; }
    return "input buffer length mismatch";
}

fn cov_matrix(data: const f64[:], n: i64, d: i64, ddof: i64) -> CovMatrix {
    if d < 1 || d > 4 || n <= ddof || ddof < 0 {
        return CovMatrix { ok: false, rc: 1, .. };
    }
    if data.len != n * d {
        return CovMatrix { ok: false, rc: 2, .. };
    }
    var means: f64[4] = [0.0; 4];
    for c in 0..d { means[c] = stats_covariance_core::col_mean(data, n, d, c); }
    var out = CovMatrix { ok: true, rc: 0, dims: d, samples: n, .. };
    let denom = (n - ddof) * 1.0;
    for a in 0..d {
        for b in a..d {
            var s = 0.0;
            for i in 0..n {
                s += (data[i * d + a] - means[a]) * (data[i * d + b] - means[b]);
            }
            let v = s / denom;
            out.cov[a * d + b] = v;
            out.cov[b * d + a] = v;
        }
    }
    return out;
}
