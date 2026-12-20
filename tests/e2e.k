import std;
import agent_tools from "..";

fn main() {
    // required=0b011 (3), allowed=0b111 (7)
    let ok = agent_tools::validate_args(7, 3, 7, 5, 1, 10);
    assert(ok.ok && ok.missing_mask == 0 && ok.unknown_mask == 0);

    let miss = agent_tools::validate_args(1, 3, 7, 5, 1, 10);
    assert(!miss.ok && miss.rc == 2 && miss.missing_mask == 2);
    assert(agent_tools::tools_diagnostic(miss.rc) == "missing required tool arguments");

    let b1 = agent_tools::validate_args(7, 8, 7, 5, 1, 10);
    assert(!b1.ok && b1.rc == 1);
    let b3 = agent_tools::validate_args(15, 3, 7, 5, 1, 10);
    assert(!b3.ok && b3.rc == 3 && b3.unknown_mask == 8);
    let b4 = agent_tools::validate_args(7, 3, 7, 99, 1, 10);
    assert(!b4.ok && b4.rc == 4);
    assert(agent_tools::tools_diagnostic(0) == "ok");
    assert(agent_tools::tools_diagnostic(1) == "invalid schema (required not subset of allowed)");
    assert(agent_tools::tools_diagnostic(3) == "unknown tool arguments rejected");
    assert(agent_tools::tools_diagnostic(4) == "numeric argument out of range");
    print("E2E OK");
}
