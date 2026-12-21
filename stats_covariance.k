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

inline fn covariance_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid dimensions or insufficient degrees of freedom"; }
    return "input buffer length mismatch";
}

inline fn cov_matrix(data: const f64[:], n: i64, d: i64, ddof: i64) -> CovMatrix {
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
            let ma = means[a & 3];
            let mb = means[b & 3];
            for i in 0..n {
                let id = i * d;
                let ka = id + a;
                let kb = id + b;
                let va = if ka >= 0 && ka < data.len { data[ka] } else { 0.0 };
                let vb = if kb >= 0 && kb < data.len { data[kb] } else { 0.0 };
                s += (va - ma) * (vb - mb);
            }
            let v = s / denom;
            out.cov[(a * d + b) & 15] = v;
            out.cov[(b * d + a) & 15] = v;
        }
    }
    return out;
}
