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

    var empty_ops: i64[>..] = [];
    let b1 = inference_trt::optimize_graph(empty_ops[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(inference_trt::trt_diagnostic(0) == "ok");
    assert(inference_trt::trt_diagnostic(1) == "empty computation graph");
    print("E2E OK");
}
