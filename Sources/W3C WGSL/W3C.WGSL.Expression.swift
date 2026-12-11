extension W3C.WGSL {
    public indirect enum Expression: Sendable, Hashable {
        case name(String)
        case bool(Bool)
        case i32(Int32)
        case u32(UInt32)
        case f32(UInt32)
        case call(String, [Self])
        case construct(Kind, [Self])
        case bitcast(Kind, Self)
        case member(Self, String)
        case element(Self, Self)
        case unary(Unary, Self)
        case binary(Self, Binary, Self)
    }
}

extension W3C.WGSL.Expression: CustomStringConvertible {
    public var description: String {
        switch self {
        case .name(let name): name
        case .bool(let value): value ? "true" : "false"
        case .i32(let value): value == .min ? "i32(-2147483648)" : "\(value)i"
        case .u32(let value): "\(value)u"
        case .f32(let bits): Self.literal(bits)
        case .call(let name, let arguments): "\(name)(\(Self.list(arguments)))"
        case .construct(let kind, let arguments): "\(kind)(\(Self.list(arguments)))"
        case .bitcast(let kind, let value): "bitcast<\(kind)>(\(value))"
        case .member(let value, let name): "\(value.operand).\(name)"
        case .element(let value, let place): "\(value.operand)[\(place)]"
        case .unary(let unary, let value): "\(unary.rawValue)\(value.operand)"
        case .binary(let first, let binary, let second): "\(first.operand) \(binary.rawValue) \(second.operand)"
        }
    }

    private static func literal(_ bits: UInt32) -> String {
        let sign = bits >> 31 == 1 ? "-" : ""
        let exponent = Int((bits >> 23) & 0xFF)
        let fraction = bits & 0x7F_FFFF
        guard exponent != 0xFF else { return "bitcast<f32>(\(bits)u)" }
        if exponent == 0, fraction == 0 { return sign + "0.0f" }
        var digits = String(fraction << 1, radix: 16)
        digits = String(repeating: "0", count: 6 - digits.count) + digits
        while digits.count > 1, digits.hasSuffix("0") { digits.removeLast() }
        return exponent == 0 ? "\(sign)0x0.\(digits)p-126f" : "\(sign)0x1.\(digits)p\(exponent - 127)f"
    }

    private static func list(_ expressions: [Self]) -> String {
        expressions.map { $0.description }.joined(separator: ", ")
    }

    private var operand: String {
        switch self {
        case .unary, .binary: "(\(self))"
        case .i32(let value) where value < 0: "(\(self))"
        default: description
        }
    }
}
