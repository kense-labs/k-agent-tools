import std;
import agent_tools from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    // required=3 (bits 0,1), allowed=7 (bits 0,1,2)
    for prov in 0..10 {
        for v_ok in 0..2 {
            let v: i64 = if v_ok == 1 { 5 } else { 99 };
            let res = agent_tools::validate_args(prov, 3, 7, v, 0, 10);
            let expected = (prov & 3) == 3 && (prov & (~7)) == 0 && v_ok == 1;
            let post = if expected {
                res.rc == 0 && res.missing_mask == 0 && res.unknown_mask == 0
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
