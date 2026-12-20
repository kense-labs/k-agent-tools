namespace core;

import std;

fn has_unknown(provided: i64, allowed: i64) -> bool {
    return (provided & (~allowed)) != 0;
}
