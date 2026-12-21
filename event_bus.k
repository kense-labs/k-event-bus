namespace event_bus;

import std;
import .internal.event_bus_core;

struct EventBus {
    count:    i64    = 0,
    active:   i64[8] = [0; 8],
    topics:   i64[8] = [0; 8],
    received: i64[8] = [0; 8],
}

struct PublishReport {
    ok:        bool = false,
    rc:        i64  = 0,
    delivered: i64  = 0,
}

fn bus_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid event topic id"; }
    return "no active subscriber for topic";
}

fn add_sub(b: EventBus&, topic: i64) -> i64 {
    if topic <= 0 || b.count >= 8 { return -1; }
    let id = b.count;
    b.active[(id) & 7] = 1;
    b.topics[(id) & 7] = topic;
    b.count += 1;
    return id;
}

fn publish(b: EventBus&, topic: i64) -> PublishReport {
    if !event_bus_core::topic_valid(topic) {
        return PublishReport { ok: false, rc: 1, delivered: 0 };
    }
    var n: i64 = 0;
    for i in 0..b.count {
        if b.active[i] == 1 && b.topics[i] == topic {
            b.received[(i) & 7] += 1;
            n += 1;
        }
    }
    if n == 0 {
        return PublishReport { ok: false, rc: 2, delivered: 0 };
    }
    return PublishReport { ok: true, rc: 0, delivered: n };
}
