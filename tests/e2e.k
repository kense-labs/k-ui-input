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
    assert(ui_input::input_diagnostic(0) == "ok");
    assert(ui_input::input_diagnostic(1) == "invalid_event_path");
    assert(ui_input::input_diagnostic(2) == "target_disabled");
    assert(ui_input::input_diagnostic(99) == "unknown_error");
    let cov_r_1 = ui_input::dispatch_input(0, false, false, true);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_nb = ui_input::dispatch_input(3, false, false, false);
    assert(cov_nb.ok && cov_nb.reached_target && cov_nb.visited == 3 && cov_nb.phase == 2);
    print("E2E OK");
}
