import std;
import sql_pool from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 8 { var p = sql_pool::Pool { .. }; sql_pool::attach(p, 1); let a, t = sql_pool::acquire_connection(p);
        let ok = sql_pool::release(p, if i < 4 { t } else { t + 1 }, (i & 1) != 0, (i & 2) != 0);
        let b, u = sql_pool::acquire_connection(p); law(i, i < 4 && i != 1, b == 1, ok == (i < 4) && p.n == 1 && (!ok || t != u)); }
}
