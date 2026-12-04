extension W3C.WGSL.Source {

    /// Where a variable from outside is bound: its group and its binding in it.
    public struct Binding: Sendable, Hashable {
        public var group: Int
        public var binding: Int

        public init(group: Int, binding: Int) {
            self.group = group
            self.binding = binding
        }
    }
}
