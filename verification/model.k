import std;
import ui_input from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for d_i in 0..4 {
        for dis in 0..2 {
            for stop in 0..2 {
                for bub in 0..2 {
                    let depth = if d_i == 0 { 0 } else { d_i * 2 };
                    let td = dis == 1;
                    let sc = stop == 1;
                    let b = bub == 1;
                    let exp = depth > 0 && !td;
                    let r = ui_input::dispatch_input(depth, td, sc, b);
                    let post = if exp {
                        if sc {
                            !r.reached_target && r.visited == 1 && r.phase == 1
                        } else {
                            r.reached_target && r.visited == (if b { depth * 2 - 1 } else { depth })
                        }
                    } else {
                        r.rc > 0 && r.visited == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
