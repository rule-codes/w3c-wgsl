import Testing
import W3C_WGSL

enum `WGSL Tests` {}

extension `WGSL Tests` {
    @Suite
    struct Source {
        @Test
        func `An entry point is written with its bindings, built-ins and operands in parentheses`() {
            let sum = W3C.WGSL.Expression.binary(.binary(.name("a"), .plus, .u32(1)), .times, .u32(2))
            let entry = W3C.WGSL.Function(
                compute: [16, 16, 1],
                name: "run",
                parameters: [.init(.vector(.u32, 3), "id", .globalInvocationID)],
                body: [
                    .let("a", .element(.name("heap"), .member(.name("id"), "x"))),
                    .if(.binary(.name("a"), .equal, .u32(0)), [.return(nil)], else: [.assign(.element(.name("heap"), .u32(0)), sum)]),
                    .loop([.break]),
                ]
            )
            let source = W3C.WGSL.Source([
                .variable(.storage(written: true), .array(.u32, nil), "heap", binding: .init(group: 0, binding: 0)),
                .variable(.private, .array(.u32, 4), "stack"),
                .constant(.f32, "one", .f32(0x3F80_0000)),
                .function(entry),
            ])
            #expect(
                source.text == """
                    @group(0) @binding(0) var<storage, read_write> heap: array<u32>;

                    var<private> stack: array<u32, 4>;

                    const one: f32 = 0x1.0p0f;

                    @compute @workgroup_size(16, 16, 1)
                    fn run(@builtin(global_invocation_id) id: vec3<u32>) {
                        let a = heap[id.x];
                        if (a == 0u) {
                            return;
                        } else {
                            heap[0u] = (a + 1u) * 2u;
                        }
                        loop {
                            break;
                        }
                    }

                    """
            )
        }

        @Test
        func `A negative integer is an operand in parentheses, and the least one is written by conversion`() {
            #expect(W3C.WGSL.Expression.unary(.minus, .i32(-3)).description == "-(-3i)")
            #expect(W3C.WGSL.Expression.i32(.min).description == "i32(-2147483648)")
            #expect(W3C.WGSL.Expression.call("atomicLoad", [.unary(.address, .element(.name("heap"), .u32(0)))]).description == "atomicLoad(&heap[0u])")
            #expect(W3C.WGSL.Kind.array(.atomic(.u32), nil).description == "array<atomic<u32>>")
        }

        @Test
        func `An f32 is written exactly in hexadecimal, and one without a literal as a bit cast`() {
            func text(_ value: Float) -> String { W3C.WGSL.Expression.f32(value.bitPattern).description }
            #expect(text(12) == "0x1.8p3f")
            #expect(text(-0.1) == "-0x1.99999ap-4f")
            #expect(text(.leastNonzeroMagnitude) == "0x0.000002p-126f")
            #expect(text(-Float.zero) == "-0.0f")
            #expect(text(.infinity) == "bitcast<f32>(2139095040u)")
        }

        @Test
        func `Equal values give equal text`() {
            func entry() -> W3C.WGSL.Source {
                W3C.WGSL.Source([
                    .constant(.f32, "half", .f32(0x3F00_0000)),
                    .function(.init(compute: [8, 1, 1], name: "run", parameters: [], body: [.let("a", .binary(.u32(1), .plus, .i32(-2)))])),
                ])
            }
            let first = entry()
            let second = entry()
            #expect(first == second)
            #expect(first.text == second.text)
            #expect(W3C.WGSL.Expression.f32(0x8000_0000).description != W3C.WGSL.Expression.f32(0).description)
        }

        @Test
        func `An f32 constant survives exactly as its bit pattern, NaN included`() {
            #expect(W3C.WGSL.Expression.f32(0x7FC0_0001).description == "bitcast<f32>(2143289345u)")
            #expect(W3C.WGSL.Expression.f32(0xFFC0_0000).description == "bitcast<f32>(4290772992u)")
            #expect(W3C.WGSL.Expression.f32(0xFF80_0000).description == "bitcast<f32>(4286578688u)")
        }

        @Test
        func `A name is written as it is given, unchecked`() {
            let source = W3C.WGSL.Source([
                .constant(.u32, "fn", .name("undeclared")),
                .constant(.u32, "fn", .binary(.name("x y"), .plus, .u32(1))),
            ])
            #expect(
                source.text == """
                    const fn: u32 = undeclared;

                    const fn: u32 = x y + 1u;

                    """
            )
        }

        @Test
        func `A helper function, its variables and a plain structure are written without attributes`() {
            let source = W3C.WGSL.Source([
                .structure(.init(name: "Pair", members: [.init(.u32, "first"), .init(.u32, "second")])),
                .function(
                    .init(
                        result: .u32,
                        name: "twice",
                        parameters: [.init(.u32, "a")],
                        body: [.var(.u32, "sum", .name("a")), .var(.structure("Pair"), "pair", nil), .return(.name("sum"))]
                    )
                ),
            ])
            #expect(
                source.text == """
                    struct Pair {
                        first: u32,
                        second: u32,
                    }

                    fn twice(a: u32) -> u32 {
                        var sum: u32 = a;
                        var pair: Pair;
                        return sum;
                    }

                    """
            )
        }

        @Test
        func `A vertex and a fragment stage are written with their places, built-ins, textures and sampler`() {
            let handed = W3C.WGSL.Structure(
                name: "Handed",
                members: [.init(.vector(.f32, 4), "position", at: .builtin(.position)), .init(.u32, "shape", at: .location(0, flat: true))]
            )
            let corner = W3C.WGSL.Function(
                stage: .vertex,
                result: .structure("Handed"),
                name: "corner",
                parameters: [.init(.u32, "vertex", .vertexIndex), .init(.u32, "instance", .instanceIndex)],
                body: [.return(nil)]
            )
            let pixel = W3C.WGSL.Function(
                stage: .fragment,
                result: .vector(.f32, 4),
                given: .location(0),
                name: "pixel",
                parameters: [.init(.vector(.f32, 4), "at", .position), .init(.u32, "shape", at: .location(0, flat: true))],
                body: [.return(.call("textureSampleLevel", [.name("sheet"), .name("between"), .member(.name("at"), "xy"), .f32(0)]))]
            )
            let source = W3C.WGSL.Source([
                .variable(nil, .texture, "sheet", binding: .init(group: 1, binding: 0)),
                .variable(nil, .sampler, "between", binding: .init(group: 0, binding: 3)),
                .structure(handed),
                .function(corner),
                .function(pixel),
            ])
            #expect(
                source.text == """
                    @group(1) @binding(0) var sheet: texture_2d<f32>;

                    @group(0) @binding(3) var between: sampler;

                    struct Handed {
                        @builtin(position) position: vec4<f32>,
                        @location(0) @interpolate(flat) shape: u32,
                    }

                    @vertex
                    fn corner(@builtin(vertex_index) vertex: u32, @builtin(instance_index) instance: u32) -> Handed {
                        return;
                    }

                    @fragment
                    fn pixel(@builtin(position) at: vec4<f32>, @location(0) @interpolate(flat) shape: u32) -> @location(0) vec4<f32> {
                        return textureSampleLevel(sheet, between, at.xy, 0.0f);
                    }

                    """
            )
        }

        @Test
        func `Every type and address space is written as the standard spells it`() {
            let kinds: [(W3C.WGSL.Kind, String)] = [
                (.bool, "bool"), (.i32, "i32"), (.u32, "u32"), (.f32, "f32"), (.scalar(.f16), "f16"),
                (.vector(.f16, 2), "vec2<f16>"), (.array(.f32, 3), "array<f32, 3>"), (.array(.i32, nil), "array<i32>"),
                (.structure("Pair"), "Pair"), (.storageTexture("rgba8unorm"), "texture_storage_2d<rgba8unorm, write>"),
                (.texture, "texture_2d<f32>"), (.sampler, "sampler"), (.atomic(.i32), "atomic<i32>"),
            ]
            for (kind, text) in kinds { #expect(kind.description == text) }
            let spaces: [(W3C.WGSL.Space, String)] = [
                (.private, "private"), (.workgroup, "workgroup"), (.uniform, "uniform"),
                (.storage(written: true), "storage, read_write"), (.storage(written: false), "storage, read"),
            ]
            for (space, text) in spaces { #expect(space.description == text) }
        }

        @Test
        func `Every form of expression is written as the standard spells it`() {
            let sum = W3C.WGSL.Expression.binary(.name("a"), .plus, .name("b"))
            let forms: [(W3C.WGSL.Expression, String)] = [
                (.bool(true), "true"), (.bool(false), "false"),
                (.i32(-3), "-3i"), (.i32(0), "0i"), (.u32(.max), "4294967295u"),
                (.construct(.vector(.f32, 2), [.f32(0), .name("a")]), "vec2<f32>(0.0f, a)"),
                (.bitcast(.u32, sum), "bitcast<u32>(a + b)"),
                (.member(sum, "x"), "(a + b).x"), (.element(sum, sum), "(a + b)[a + b]"),
                (.unary(.not, .name("a")), "!a"), (.unary(.complement, sum), "~(a + b)"),
                (.binary(.i32(-1), .minus, .i32(0)), "(-1i) - 0i"),
            ]
            for (form, text) in forms { #expect(form.description == text) }
        }

        @Test
        func `The digits of an f32 keep their leading zeros and lose their trailing ones`() {
            func text(_ bits: UInt32) -> String { W3C.WGSL.Expression.f32(bits).description }
            #expect(text(0x3F80_0001) == "0x1.000002p0f")
            #expect(text(0x3FFF_FFFF) == "0x1.fffffep0f")
            #expect(text(0x3F80_8000) == "0x1.01p0f")
            #expect(text(0x7F7F_FFFF) == "0x1.fffffep127f")
            #expect(text(0x0080_0000) == "0x1.0p-126f")
            #expect(text(0x807F_FFFF) == "-0x0.fffffep-126f")
        }

        @Test
        func `Every other statement and item is written on its own lines`() {
            let run = W3C.WGSL.Function(
                name: "run",
                parameters: [],
                body: [
                    .loop([.if(.bool(true), [.continue]), .call("visit", [.u32(1), .name("a")])]),
                    .return(.name("a")),
                ]
            )
            let source = W3C.WGSL.Source([
                .enable("f16"),
                .variable(.storage(written: false), .array(.u32, nil), "input", binding: .init(group: 1, binding: 2)),
                .function(run),
            ])
            #expect(
                source.text == """
                    enable f16;

                    @group(1) @binding(2) var<storage, read> input: array<u32>;

                    fn run() {
                        loop {
                            if (true) {
                                continue;
                            }
                            visit(1u, a);
                        }
                        return a;
                    }

                    """
            )
        }
    }
}
