import std;
import event_bus from "..";

fn main() {
    var b = event_bus::EventBus { .. };
    let s0 = event_bus::add_sub(b, 7);
    let _ = event_bus::add_sub(b, 7);
    b.active[s0] = 0; // unsubscribed

    let r = event_bus::publish(b, 7);
    assert(r.ok && r.delivered == 1 && b.received[0] == 0 && b.received[1] == 1);

    let miss = event_bus::publish(b, 9);
    assert(!miss.ok && miss.rc == 2);
    assert(event_bus::bus_diagnostic(miss.rc) == "no active subscriber for topic");
    let e1 = event_bus::publish(b, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
