import std;
import sql_pool from "..";

fn main() {
    var p = sql_pool::Pool { .. }; assert(sql_pool::attach(p, 1) && sql_pool::attach(p, 2));
    let a, x = sql_pool::acquire_connection(p); let b, y = sql_pool::acquire_connection(p); assert(a != b);
    let c0, z0 = sql_pool::acquire_connection(p); assert(c0 == 0 && z0 == 0);
    assert(sql_pool::release(p, x, true, false) && sql_pool::release(p, y, true, true) && !sql_pool::release(p, y, false, false));
    let c, z = sql_pool::acquire_connection(p); assert(c == 2 && z != y);
    print("E2E OK");
}
