namespace inference_trt_core;

import std;

inline fn can_fuse_pair(a: i64, b: i64) -> bool {
    return (a == 1 && b == 2) || (a == 2 && b == 3);
}
