extension W3C.WGSL.Source {
    public enum Item: Sendable, Hashable {
        case enable(String)
        case variable(W3C.WGSL.Space?, W3C.WGSL.Kind, String, binding: Binding? = nil)
        case constant(W3C.WGSL.Kind, String, W3C.WGSL.Expression)
        case structure(W3C.WGSL.Structure)
        case function(W3C.WGSL.Function)
    }
}
