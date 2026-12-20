import std;
import ui_input from "..";

fn main() {
    let r = ui_input::dispatch_input(3, false, false, true);
    assert(r.ok && r.reached_target && r.visited == 5 && r.phase == 3);

    let e = ui_input::dispatch_input(3, true, false, true);
    assert(!e.ok && e.rc == 2);
    assert(ui_input::input_diagnostic(e.rc) == "target_disabled");

    let c = ui_input::dispatch_input(3, false, true, true);
    assert(c.ok && !c.reached_target && c.visited == 1 && c.phase == 1);
    print("E2E OK");
}
