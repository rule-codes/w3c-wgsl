extension W3C.WGSL {
    public enum Space: Sendable, Hashable {
        case `private`
        case workgroup
        case uniform
        case storage(written: Bool)
    }
}

extension W3C.WGSL.Space: CustomStringConvertible {
    public var description: String {
        switch self {
        case .private: "private"
        case .workgroup: "workgroup"
        case .uniform: "uniform"
        case .storage(let written): written ? "storage, read_write" : "storage, read"
        }
    }
}
