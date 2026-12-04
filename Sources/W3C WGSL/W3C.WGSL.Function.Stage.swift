extension W3C.WGSL.Function {
    /// A stage of a pipeline that draws, by its spelling.
    public enum Stage: String, Sendable, Hashable, CaseIterable {
        case vertex
        case fragment
    }
}
