extension W3C.WGSL.Source {

    public struct Binding: Sendable, Hashable {
        public var group: Int
        public var binding: Int

        public init(group: Ordinal, binding: Ordinal) {
            self.group = Int(bitPattern: group)
            self.binding = Int(bitPattern: binding)
        }
    }
}
