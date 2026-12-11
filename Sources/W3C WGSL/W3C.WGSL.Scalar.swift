extension W3C.WGSL {
    public enum Scalar: String, Sendable, Hashable, CaseIterable {
        case bool
        case i32
        case u32
        case f32
        case f16
    }
}
