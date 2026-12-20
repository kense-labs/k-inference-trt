import std;
import inference_trt from "..";

fn main() {
    let ops = [1, 2, 3, 1, 2];
    let r = inference_trt::optimize_graph(ops[..]);
    assert(r.ok && r.orig_nodes == 5 && r.fusions == 3 && r.fused_nodes == 2);

    let bad_ops = [1, 7, 3];
    let bad = inference_trt::optimize_graph(bad_ops[..]);
    assert(!bad.ok && bad.rc == 2 && bad.failed_node == 1);
    assert(inference_trt::trt_diagnostic(bad.rc) == "unsupported operator node cannot be optimized");
    print("E2E OK");
}
