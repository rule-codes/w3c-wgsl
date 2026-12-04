extension W3C.WGSL.Function {

    /// A built-in value an entry point is handed, by its spelling.
    public enum Builtin: String, Sendable, Hashable, CaseIterable {
        case globalInvocationID = "global_invocation_id"
        case localInvocationID = "local_invocation_id"
        case localInvocationIndex = "local_invocation_index"
        case workgroupID = "workgroup_id"
        case subgroupInvocationID = "subgroup_invocation_id"
        case subgroupSize = "subgroup_size"
        case vertexIndex = "vertex_index"
        case instanceIndex = "instance_index"
        case position = "position"
    }
}
