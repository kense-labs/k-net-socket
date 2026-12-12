import std;
import net_socket from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 8 { var p = net_socket::Pool { .. }; for j in i { net_socket::add(p, j + 1); }
        for j in 8 { let id, t = net_socket::borrow_socket(p); law(i * 16 + j, j < i, id > 0, if j < i { id == j + 1 && t == j + 1 } else { p.next == i + 1 }); }
        for j in 8 { let first = net_socket::release(p, j + 1); law(i * 16 + 8 + j, j < i, first, !net_socket::release(p, j + 1)); } }
}
