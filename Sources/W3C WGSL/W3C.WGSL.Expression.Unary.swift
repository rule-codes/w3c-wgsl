extension W3C.WGSL.Expression {
    public enum Unary: String, Sendable, Hashable, CaseIterable {
        case minus = "-"
        case complement = "~"
        case not = "!"
        case address = "&"
    }
}
