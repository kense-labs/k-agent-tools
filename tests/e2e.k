import std;
import agent_tools from "..";

fn main() {
    // required=0b011 (3), allowed=0b111 (7)
    let ok = agent_tools::validate_args(7, 3, 7, 5, 1, 10);
    assert(ok.ok && ok.missing_mask == 0 && ok.unknown_mask == 0);

    let miss = agent_tools::validate_args(1, 3, 7, 5, 1, 10);
    assert(!miss.ok && miss.rc == 2 && miss.missing_mask == 2);
    assert(agent_tools::tools_diagnostic(miss.rc) == "missing required tool arguments");
    print("E2E OK");
}
