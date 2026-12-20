import std;
import math;
import stats_covariance from "..";

fn main() {
    // 3 samples of 2 features: (1,2), (2,4), (3,6)
    let x = [1.0, 2.0, 2.0, 4.0, 3.0, 6.0];
    let r = stats_covariance::cov_matrix(x[..], 3, 2, 1);
    assert(r.ok && abs(r.cov[0] - 1.0) < 1.0e-12 && abs(r.cov[1] - 2.0) < 1.0e-12 && abs(r.cov[3] - 4.0) < 1.0e-12);

    let bad = stats_covariance::cov_matrix(x[0..2], 1, 2, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_covariance::covariance_diagnostic(bad.rc) == "invalid dimensions or insufficient degrees of freedom");

    let x4 = [1.0, 0.0, 2.0, 3.0, 3.0, 2.0, 4.0, 5.0];
    let r4 = stats_covariance::cov_matrix(x4[..], 2, 4, 1);
    assert(r4.ok && r4.dims == 4 && r4.cov[0] >= 0.0);

    let bad_len = stats_covariance::cov_matrix(x[..], 2, 2, 0);
    assert(!bad_len.ok && bad_len.rc == 2);
    assert(stats_covariance::covariance_diagnostic(0) == "ok");
    assert(stats_covariance::covariance_diagnostic(2) == "input buffer length mismatch");
    print("E2E OK");
}
