import std;
import event_bus from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a0 in 0..2 {
        for a1 in 0..2 {
            for pub_t in 0..4 {
                var b = event_bus::EventBus { .. };
                let s0 = event_bus::add_sub(b, 1);
                let s1 = event_bus::add_sub(b, 2);
                b.active[s0] = a0;
                b.active[s1] = a1;
                var want: i64 = 0;
                if pub_t == 1 && a0 == 1 { want += 1; }
                if pub_t == 2 && a1 == 1 { want += 1; }
                let exp = pub_t > 0 && want > 0;
                let r = event_bus::publish(b, pub_t);
                let post = if exp { r.rc == 0 && r.delivered == want } else { r.rc > 0 && r.delivered == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
