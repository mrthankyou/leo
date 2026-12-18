/*
[case]
program = "optfinal_caller.aleo"
function = "e0"
input = ["3u8", "true"]

[case]
program = "optfinal_caller.aleo"
function = "e0"
input = ["4u8", "false"]
*/

// A Final's type lists the types of the values its final block captures. The callee captures
// optionals (`u8?`, `P?` and `[u8?; 2]`); the caller holds the Final and runs it, and has its own `u8?`.
// Option lowering must give the captured optionals the callee's wrapper structs in both programs.

struct P { x: u8, y: u8 }

program optfinal_callee.aleo {
    mapping m: u8 => u8;
    fn put(k: u8, some: bool) -> Final {
        let o: u8? = none;
        if some { o = k; }
        let p: P? = none;
        if some { p = P { x: k, y: k }; }
        let arr: [u8?; 2] = [o, none];
        return final {
            m.set(k, o.unwrap_or(100u8) + p.unwrap_or(P { x: 1u8, y: 1u8 }).x + arr[1u32].unwrap_or(7u8));
        };
    }
    @noupgrade
    constructor() {}
}

// --- Next Program --- //
import optfinal_callee.aleo;

program optfinal_caller.aleo {
    mapping seen: u8 => u8;
    fn e0(k: u8, some: bool) -> Final {
        let mine: u8? = k;
        let f: Final = optfinal_callee.aleo::put(k, some);
        return final {
            f.run();
            let expected: u8 = some ? k + k + 7u8 : 100u8 + 1u8 + 7u8;
            assert_eq(optfinal_callee.aleo::m.get(k), expected);
            seen.set(k, mine.unwrap());
        };
    }
    @noupgrade
    constructor() {}
}
