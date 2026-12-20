import std;
import ipc_notify from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for alive in 0..2 {
        for last_v in 0..3 {
            for ver in 0..4 {
                var n = ipc_notify::PeerNotifier { peer_alive: alive == 1, closed: false, last_version: last_v, sent: 0 };
                let exp = alive == 1 && ver > last_v;
                let r = ipc_notify::notify_peer(n, ver);
                let post = if exp { r.rc == 0 && n.last_version == ver && n.sent == 1 } else { r.rc > 0 && n.sent == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
