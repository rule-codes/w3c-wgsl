import Product_Macro

extension W3C.WGSL {
    @Memberwise
    public struct Function: Sendable, Hashable {
        public var compute: [Int]?
        public var stage: Stage?
        public var result: Kind?
        public var given: Attribute?
        public var name: String
        public var parameters: [Parameter]
        public var body: [Statement]
    }
}

extension W3C.WGSL.Function {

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
