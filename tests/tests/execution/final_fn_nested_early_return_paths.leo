/*
[case]
program = "nested_return_paths.aleo"
function = "e0"
input = ["0u8"]

[case]
program = "nested_return_paths.aleo"
function = "e0"
input = ["2u8"]

[case]
program = "nested_return_paths.aleo"
function = "e0"
input = ["3u8"]

[case]
program = "nested_return_paths.aleo"
function = "e0"
input = ["4u8"]

[case]
program = "nested_return_paths.aleo"
function = "e0"
input = ["9u8"]
*/
// Every path through nested early returns, some of which combine into one condition,
// returns the right value: the final block checks it against a ternary.
program nested_return_paths.aleo {
    mapping m: u8 => u8;
    fn e0(k: u8) -> Final {
        return final {
            let x: u8 = f(k);
            let expected: u8 = k > 3u8 && k != 9u8 ? 7u8 : k == 9u8 ? 8u8 : k + 1u8;
            assert_eq(x, expected);
            m.set(k, x);
        };
    }
    final fn f(k: u8) -> u8 {
        if k > 1u8 {
            let big: bool = k > 2u8;
            if big {
                if k > 3u8 {
                    if k == 9u8 {
                        m.set(100u8, k);
                        return 8u8;
                    }
                    return 7u8;
                }
            }
        }
        m.set(101u8, k);
        return k + 1u8;
    }
    @noupgrade
    constructor() {}
}
