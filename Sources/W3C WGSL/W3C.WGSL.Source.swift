extension W3C.WGSL {
    /// Source text: declarations in order.
    public struct Source: Sendable, Hashable {
        public var items: [Item]

        public init(_ items: [Item]) {
            self.items = items
        }
    }
}

extension W3C.WGSL.Source {

    /// The text.
    public var text: String {
        items.map { item in
            switch item {
            case .enable(let name): "enable \(name);"

            case .variable(let space, let kind, let name, let binding):
                (binding.map { "@group(\($0.group)) @binding(\($0.binding)) " } ?? "") + "var" + (space.map { "<\($0)>" } ?? "") + " \(name): \(kind);"

            case .constant(let kind, let name, let value): "const \(name): \(kind) = \(value);"

            case .structure(let structure):
                (["struct \(structure.name) {"] + structure.members.map { "    " + ($0.attribute.map { "\($0) " } ?? "") + "\($0.name): \($0.kind)," } + ["}"]).joined(separator: "\n")

            case .function(let function):
                ([function.head + " {"] + function.body.flatMap { $0.lines(1) } + ["}"]).joined(separator: "\n")
            }
        }
        .joined(separator: "\n\n") + "\n"
    }
}
