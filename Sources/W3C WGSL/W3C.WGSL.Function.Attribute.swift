extension W3C.WGSL.Function {

    public enum Attribute: Sendable, Hashable {
        case builtin(Builtin)
        case location(Int, flat: Bool = false)
    }
}

extension W3C.WGSL.Function.Attribute: CustomStringConvertible {
    public var description: String {
        switch self {
        case .builtin(let builtin): "@builtin(\(builtin.rawValue))"
        case .location(let place, let flat): "@location(\(place))" + (flat ? " @interpolate(flat)" : "")
        }
    }
}
