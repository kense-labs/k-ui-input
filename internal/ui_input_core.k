namespace ui_input_core;

fn total_hops(depth: i64, bubble: bool) -> i64 {
    if bubble { return depth * 2 - 1; }
    return depth;
}
