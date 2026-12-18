/*
[case]
program = "nested_return.aleo"
function = "e0"
input = ["3u8"]
*/
// The early return sits three `if`s deep. The code after it used to be copied once per
// enclosing `if`: 33 `set` commands for 11 in the source, over snarkVM's limit of 32
// (#29716). The nested conditions are now combined, so each write appears once.
program nested_return.aleo {
    mapping m: u8 => u8;
    fn e0(k: u8) -> Final { return final { let x: u8 = f(k); }; }
    final fn f(k: u8) -> u8 {
        if k > 1u8 { if k > 2u8 { if k > 3u8 { return 7u8; } } }
        m.set(1u8, k); m.set(2u8, k); m.set(3u8, k); m.set(4u8, k); m.set(5u8, k); m.set(6u8, k);
        m.set(7u8, k); m.set(8u8, k); m.set(9u8, k); m.set(10u8, k); m.set(11u8, k);
        return k;
    }
    @noupgrade
    constructor() {}
}
