extension W3C.WGSL.Source {
    /// A declaration.
    public enum Item: Sendable, Hashable {
        /// An extension the text needs, such as `f16`.
        case enable(String)
        /// A variable in an address space, bound to a group and binding where it comes from outside.
        case variable(W3C.WGSL.Space?, W3C.WGSL.Kind, String, binding: Binding? = nil)
        /// A constant of a type, such as an array of words.
        case constant(W3C.WGSL.Kind, String, W3C.WGSL.Expression)
        case structure(W3C.WGSL.Structure)
        case function(W3C.WGSL.Function)
    }
}
