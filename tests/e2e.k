import std;
import net_socket from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let port = net::local_port(l);
    let c = net::connect_tcp("127.0.0.1", port, 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer);

    var p = net_socket::Pool { .. }; assert(net_socket::add(p, c) && !net_socket::add(p, c)); let id, t = net_socket::borrow_socket(p);
    assert(!net_socket::close(p) && net::write(id, "x") == 1); var b: u8[>..] = []; assert(net::read(peer, b, 1) == 1 && b[..] == "x");
    let id2, t2 = net_socket::borrow_socket(p); assert(id2 == -1 && t2 == 0);
    assert(net_socket::release(p, t) && net_socket::close(p));
    print("E2E OK");
}
