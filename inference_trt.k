namespace inference_trt;

import std;
import .internal.inference_trt_core;

struct TrtPlan {
    ok:          bool = false,
    rc:          i64  = 0,
    orig_nodes:  i64  = 0,
    fused_nodes: i64  = 0,
    fusions:     i64  = 0,
    failed_node: i64  = -1,
}

inline fn trt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty computation graph"; }
    return "unsupported operator node cannot be optimized";
}

// ops: 1=MATMUL, 2=BIAS, 3=RELU
inline fn optimize_graph(ops: const i64[:]) -> TrtPlan {
    let n = ops.len;
    if n < 1 {
        return TrtPlan { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if ops[i] < 1 || ops[i] > 3 {
            return TrtPlan { ok: false, rc: 2, orig_nodes: n, failed_node: i, .. };
        }
    }
    var fused: i64 = 0;
    var i:     i64 = 0;
    while i < n {
        if i + 2 < n && ops[i] == 1 && ops[i + 1] == 2 && ops[i + 2] == 3 {
            fused += 2;
            i += 3;
        } else if i + 1 < n && inference_trt_core::can_fuse_pair(ops[i], ops[i + 1]) {
            fused += 1;
            i += 2;
        } else {
            i += 1;
        }
    }
    return TrtPlan { ok: true, rc: 0, orig_nodes: n, fused_nodes: n - fused, fusions: fused, failed_node: -1 };
}
