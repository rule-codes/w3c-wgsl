extension W3C.WGSL.Function {

    /// What an entry point is handed in a parameter, or gives in a result or a member of it.
    public enum Attribute: Sendable, Hashable {
        /// A built-in value.
        case builtin(Builtin)
        /// A value one stage hands the next at a numbered place, not interpolated where `flat`.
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
