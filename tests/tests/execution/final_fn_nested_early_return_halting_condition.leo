/*
[case]
program = "nested_return_halt.aleo"
function = "e0"
input = ["0u8"]

[case]
program = "nested_return_halt.aleo"
function = "e0"
input = ["4u8"]

[case]
program = "nested_return_halt.aleo"
function = "e0"
input = ["2u8"]
*/
// The inner condition divides by `k`, which halts when `k` is 0. It must not be evaluated
// unless the outer condition holds, so these conditions are not combined.
program nested_return_halt.aleo {
    mapping m: u8 => u8;
    fn e0(k: u8) -> Final {
        return final {
            let x: u8 = f(k);
            m.set(k, x);
        };
    }
    final fn f(k: u8) -> u8 {
        if k != 0u8 {
            if 10u8 / k > 2u8 {
                return 7u8;
            }
        }
        m.set(1u8, k); m.set(2u8, k);
        return k;
    }
    @noupgrade
    constructor() {}
}
