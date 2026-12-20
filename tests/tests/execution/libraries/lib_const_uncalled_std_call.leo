/*
[case]
program = "main.aleo"
function = "compute"
input = ["5u32"]
*/

// Test: a library with a const keeps its uncalled functions, and the std functions they call
// must be kept too. shift(5) = 5 + 10 = 15.

// --- library: math_lib --- //

export const OFFSET: u32 = 10u32;

export fn shift(x: u32) -> u32 {
    return x + OFFSET;
}

// Not called by the program.
export fn id() -> address {
    return std::ctx::id();
}

// Not called by the program.
export fn hash(x: u8) -> field {
    return std::hash::bhp256::hash_u8_to_field(x);
}

// --- Next Program --- //

program main.aleo {
    fn compute(x: u32) -> u32 {
        return math_lib::shift(x);
    }

    @noupgrade
    constructor() {}
}
