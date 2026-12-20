/*
seed = 123456789

[case]
program = "test.aleo"
function = "main"
input = ["3u8"]
*/

// A record literal whose fields are all constants can be cast to `dyn record`.
// Constant propagation cannot evaluate this cast, so it must leave it in place.
program test.aleo {
    record R {
        owner: address,
        k: u8,
    }

    fn main(k: u8) -> u8 {
        let d: dyn record = (R { owner: aleo1rhgdu77hgyqd3xjj8ucu3jj9r2krwz6mnzyd80gncr5fxcwlh5rsvzp9px, k: 1u8 } as dyn record);
        let v: u8 = d.k;
        return v + k;
    }

    @noupgrade
    constructor() {}
}
