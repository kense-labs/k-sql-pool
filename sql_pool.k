namespace sql_pool;

import std;

struct Slot { id: i64 = 0, ticket: i64 = 0, healthy: bool = true }
struct Pool { slots: Slot[16] = [Slot { .. }; 16], n: i64 = 0, next: i64 = 1 }
inline fn attach(p: Pool&, id: i64) -> bool {
    if p.n < 0 || p.n >= 16 || id <= 0 { return false; }
    for j in p.n { if p.slots[j & 15].id == id { return false; } }
    p.slots[p.n & 15] = Slot { id, .. }; p.n += 1; return true;
}
inline fn acquire_connection(p: Pool&) -> i64, i64 {
    if p.next == 9223372036854775807 || p.n < 0 || p.n > 16 { return 0, 0; }
    for j in p.n {
        let idx = j & 15;
        if p.slots[idx].healthy && p.slots[idx].ticket == 0 {
            let t = p.next; p.slots[idx].ticket = t; p.next = t + 1; return p.slots[idx].id, t;
        }
    }
    return 0, 0;
}
inline fn release(p: Pool&, ticket: i64, dirty: bool, rolled_back: bool) -> bool {
    if ticket <= 0 || p.n < 0 || p.n > 16 { return false; }
    for j in p.n { if p.slots[j].ticket == ticket {
        p.slots[j].ticket = 0; if dirty && !rolled_back { p.slots[j].healthy = false; } return true; } }
    return false;
}
