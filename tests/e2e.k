import std;
import ipc_notify from "..";

fn main() {
    var n = ipc_notify::PeerNotifier { .. };
    let r1 = ipc_notify::notify_peer(n, 1);
    assert(r1.ok && r1.version == 1 && n.sent == 1);

    let dup = ipc_notify::notify_peer(n, 1);
    assert(!dup.ok && dup.rc == 2);
    assert(ipc_notify::notify_diagnostic(dup.rc) == "stale or non-monotonic notification version");

    n.peer_alive = false;
    assert(!ipc_notify::notify_peer(n, 2).ok && n.closed);
    print("E2E OK");
}
