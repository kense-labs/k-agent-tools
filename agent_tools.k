namespace agent_tools;

import std;
import .internal.agent_tools_core;

struct ArgVerdict {
    ok:           bool = false,
    rc:           i64  = 0,
    missing_mask: i64  = 0,
    unknown_mask: i64  = 0,
}

inline fn tools_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid schema (required not subset of allowed)"; }
    if rc == 2 { return "missing required tool arguments"; }
    if rc == 3 { return "unknown tool arguments rejected"; }
    return "numeric argument out of range";
}

inline fn validate_args(provided_mask: i64, required_mask: i64, allowed_mask: i64, val: i64, lo: i64, hi: i64) -> ArgVerdict {
    if (required_mask & (~allowed_mask)) != 0 || lo > hi {
        return ArgVerdict { ok: false, rc: 1, .. };
    }
    if (provided_mask & required_mask) != required_mask {
        return ArgVerdict { ok: false, rc: 2, missing_mask: required_mask & (~provided_mask), .. };
    }
    if agent_tools_core::has_unknown(provided_mask, allowed_mask) {
        return ArgVerdict { ok: false, rc: 3, unknown_mask: provided_mask & (~allowed_mask), .. };
    }
    if val < lo || val > hi {
        return ArgVerdict { ok: false, rc: 4, .. };
    }
    return ArgVerdict { ok: true, rc: 0, missing_mask: 0, unknown_mask: 0 };
}
