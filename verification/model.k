import std;
import inference_trt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op0 in 1..4 {
        for op1 in 1..5 {
            let ops = [op0, op1];
            let res = inference_trt::optimize_graph(ops[..]);
            let expected = op1 <= 3;
            let exp_fuse: i64 = if (op0 == 1 && op1 == 2) || (op0 == 2 && op1 == 3) { 1 } else { 0 };
            let post = if expected {
                res.rc == 0 && res.fusions == exp_fuse && res.fused_nodes == 2 - exp_fuse
            } else {
                res.rc == 2 && res.failed_node == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
