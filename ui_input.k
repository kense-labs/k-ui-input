namespace ui_input;

import std;
import .internal.ui_input_core;

struct DispatchResult {
    ok:             bool = false,
    rc:             i64  = 0,
    reached_target: bool = false,
    visited:        i64  = 0,
    phase:          i64  = 0,
}

inline fn input_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_event_path"; }
    if rc == 2 { return "target_disabled"; }
    return "unknown_error";
}

inline fn dispatch_input(depth: i64, target_disabled: bool, stop_at_capture: bool, bubbles: bool) -> DispatchResult {
    if depth <= 0 || depth > 32 {
        return DispatchResult { ok: false, rc: 1, .. };
    }
    if target_disabled {
        return DispatchResult { ok: false, rc: 2, .. };
    }
    if stop_at_capture {
        return DispatchResult { ok: true, rc: 0, reached_target: false, visited: 1, phase: 1 };
    }
    let hops = ui_input_core::total_hops(depth, bubbles);
    let end_phase = if bubbles && depth > 1 { 3 } else { 2 };
    return DispatchResult { ok: true, rc: 0, reached_target: true, visited: hops, phase: end_phase };
}
