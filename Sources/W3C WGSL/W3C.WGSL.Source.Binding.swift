extension W3C.WGSL.Source {

    /// Where a variable from outside is bound: its group and its binding in it.
    public struct Binding: Sendable, Hashable {
        public var group: Int
        public var binding: Int

        public init(group: Ordinal, binding: Ordinal) {
            self.group = Int(bitPattern: group)
            self.binding = Int(bitPattern: binding)
        }
    }
}

extension W3C.WGSL.Source.Binding {
    @_disfavoredOverload
    @available(*, deprecated, message: "rewrite: Binding.init(group: Ordinal(UInt($0)), binding: Ordinal(UInt($1)))")
    public init<Number: BinaryInteger>(group: Number, binding: Number) {
        self.init(group: Ordinal(UInt(group)), binding: Ordinal(UInt(binding)))
    }
}
