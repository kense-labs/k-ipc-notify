namespace ipc_notify_core;

import std;

inline fn peer_ready(alive: bool, closed: bool) -> bool {
    return alive && !closed;
}
