namespace net_socket;

import std;
import net;

struct Pool { ids: i64[32] = [0; 32], token: i64[32] = [0; 32], n: i64 = 0, next: i64 = 1 }
inline fn add(p: Pool&, id: i64) -> bool {
    if p.n == 32 || id <= 0 { return false; } for i in p.n { if p.ids[i] == id { return false; } }
    p.ids[p.n] = id; p.n += 1; return true;
}
inline fn borrow_socket(p: Pool&) -> i64, i64 {
    if p.next == 9223372036854775807 { return -1, 0; }
    for i in p.n { if p.token[i] == 0 { p.token[i] = p.next; p.next += 1; return p.ids[i], p.token[i]; } }
    return -1, 0;
}
inline fn release(p: Pool&, ticket: i64) -> bool {
    if ticket <= 0 { return false; } for i in p.n { if p.token[i] == ticket { p.token[i] = 0; return true; } } return false;
}
inline fn close(p: Pool&) -> bool { for i in p.n { if p.token[i] != 0 { return false; } }
    for i in p.n { net::close(p.ids[i]); } p.n = 0; return true; }
