/*
[case]
program = "main.aleo"
function = "compute"
input = ["5u32"]
*/

// Test: same as lib_const_uncalled_std_call, with the const and an uncalled function in a
// submodule. shift(5) = 5 + 10 = 15.

// --- library: math_lib --- //

export fn shift(x: u32) -> u32 {
    return x + math_lib::consts::OFFSET;
}

// Not called by the program.
export fn id() -> address {
    return std::ctx::id();
}

// --- Next Module: consts.leo --- //
export const OFFSET: u32 = 10u32;

// Not called by the program.
export fn caller() -> address {
    return std::ctx::caller();
}

// --- Next Program --- //

program main.aleo {
    fn compute(x: u32) -> u32 {
        return math_lib::shift(x);
    }

    @noupgrade
    constructor() {}
}
