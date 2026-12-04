extension W3C.WGSL.Expression {
    /// A prefix operator, by its spelling.
    public enum Unary: String, Sendable, Hashable, CaseIterable {
        case minus = "-"
        case complement = "~"
        case not = "!"
        /// The reference to a place, as an atomic operation takes it.
        case address = "&"
    }
}
