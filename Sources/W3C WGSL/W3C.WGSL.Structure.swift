extension W3C.WGSL {
    /// A structure: named members of types, in order.
    public struct Structure: Sendable, Hashable {
        public var name: String
        public var members: [Member]

        public init(name: String, members: [Member]) {
            self.name = name
            self.members = members
        }
    }
}
