extension W3C.WGSL {
    /// A function, or an entry point of a compute shader or of a stage that draws.
    public struct Function: Sendable, Hashable {
        /// The workgroup's size for an entry point of a compute shader, or nil.
        public var compute: [Int]?
        /// The stage an entry point that draws is, or nil.
        public var stage: Stage?
        public var result: Kind?
        /// What an entry point's result is, when it is not a structure whose members say so.
        public var given: Attribute?
        public var name: String
        public var parameters: [Parameter]
        public var body: [Statement]

        public init(
            compute: [Int]? = nil,
            stage: Stage? = nil,
            result: Kind? = nil,
            given: Attribute? = nil,
            name: String,
            parameters: [Parameter],
            body: [Statement]
        ) {
            self.compute = compute
            self.stage = stage
            self.result = result
            self.given = given
            self.name = name
            self.parameters = parameters
            self.body = body
        }
    }
}

extension W3C.WGSL.Function {

    /// The first line, without the body.
    var head: String {
        let list = parameters.map { parameter in
            (parameter.attribute.map { "\($0) " } ?? "") + "\(parameter.name): \(parameter.kind)"
        }
        let attribute =
            compute.map { "@compute @workgroup_size(\($0.map(String.init).joined(separator: ", ")))\n" } ?? stage.map { stage in "@\(stage.rawValue)\n" } ?? ""
        let gives = result.map { " -> " + (given.map { "\($0) " } ?? "") + "\($0)" } ?? ""
        return attribute + "fn \(name)(\(list.joined(separator: ", ")))" + gives
    }
}
