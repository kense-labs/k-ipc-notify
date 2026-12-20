namespace core;

import std;

fn peer_ready(alive: bool, closed: bool) -> bool {
    return alive && !closed;
}
