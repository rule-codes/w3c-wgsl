extension W3C.WGSL.Function {

    /// A parameter, with what an entry point is handed in it.
    public struct Parameter: Sendable, Hashable {
        public var kind: W3C.WGSL.Kind
        public var name: String
        public var attribute: Attribute?

        public init(_ kind: W3C.WGSL.Kind, _ name: String, _ builtin: Builtin? = nil) {
            self.kind = kind
            self.name = name
            self.attribute = builtin.map(Attribute.builtin)
        }

        public init(_ kind: W3C.WGSL.Kind, _ name: String, at attribute: Attribute) {
            self.kind = kind
            self.name = name
            self.attribute = attribute
        }
    }
}
