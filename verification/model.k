import std;
import math;
import stats_covariance from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ds = [0, 1, 2, 4];
    for di in 0..4 {
        let d = ds[di];
        for n in 1..4 {
            let dd = if d < 1 { 1 } else { d };
            var x: f64[>..] = [];
            for i in 0..n {
                for c in 0..dd { x.push(((i + 1) * (c + 1)) * 1.0); }
            }
            let res = stats_covariance::cov_matrix(x[..], n, d, 1);
            let exp = d >= 1 && d <= 4 && n > 1;
            var post = !exp && res.rc == 1;
            if exp {
                post = res.rc == 0 && res.dims == d && res.cov[0] >= 0.0;
                if d >= 2 { post = post && abs(res.cov[1] - res.cov[d]) < 1.0e-12; }
            }
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
