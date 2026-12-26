/*
[case]
program = "nested_root_top.aleo"
function = "main"
input = []
*/
// The same as `generic_struct_root_nested_generic_calls`, at the root of an imported program.
// `unused` is never called, so it must not keep `Pair` in the imported program's bytecode.
struct Pair::[N: u32] {
    x: u32,
}

fn outer::[M: u32]() -> u32 {
    return inner::[M](Pair::[M] { x: M });
}

fn inner::[N: u32](q: Pair::[N]) -> u32 {
    let p: Pair::[N] = Pair::[N] { x: N };
    return p.x + q.x;
}

fn unused::[N: u32]() -> u32 {
    let p: Pair::[N] = Pair::[N] { x: N };
    return p.x;
}

program nested_root_base.aleo {
    fn get() -> u32 {
        return outer::[2u32]();
    }

    @noupgrade
    constructor() {}
}

// --- Next Program --- //

import nested_root_base.aleo;

program nested_root_top.aleo {
    fn main() -> u32 {
        return nested_root_base.aleo::get();
    }

    @noupgrade
    constructor() {}
}
