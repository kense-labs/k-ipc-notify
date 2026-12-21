namespace ipc_notify;

import std;
import .internal.ipc_notify_core;

struct PeerNotifier {
    peer_alive:   bool = true,
    closed:       bool = false,
    last_version: i64  = 0,
    sent:         i64  = 0,
}

struct NotifyOutcome {
    ok:      bool = false,
    rc:      i64  = 0,
    version: i64  = 0,
}

inline fn notify_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "peer disappeared; notifier closed"; }
    return "stale or non-monotonic notification version";
}

inline fn notify_peer(n: PeerNotifier&, version: i64) -> NotifyOutcome {
    if !ipc_notify_core::peer_ready(n.peer_alive, n.closed) {
        n.closed = true;
        return NotifyOutcome { ok: false, rc: 1, version: n.last_version };
    }
    if version <= n.last_version {
        return NotifyOutcome { ok: false, rc: 2, version: n.last_version };
    }
    n.last_version = version;
    n.sent += 1;
    return NotifyOutcome { ok: true, rc: 0, version: version };
}
