# w3c-wgsl

An independent implementation of W3C WGSL. Not affiliated with, endorsed by or certified by the W3C.

Use this package to build source text in WGSL, the WebGPU Shading Language of the W3C, from values, as a code generator does.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-wgsl", branch: "main")`
- `.product(name: "W3C WGSL", package: "w3c-wgsl")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `W3C WGSL` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_WGSL

- `W3C.WGSL` (enum)
- `W3C.WGSL.Expression` (enum)
- `W3C.WGSL.Expression.Binary` (enum)
- `W3C.WGSL.Expression.Unary` (enum)
- `W3C.WGSL.Function` (struct)
- `W3C.WGSL.Function.Attribute` (enum)
- `W3C.WGSL.Function.Builtin` (enum)
- `W3C.WGSL.Function.Parameter` (struct)
- `W3C.WGSL.Function.Stage` (enum)
- `W3C.WGSL.Kind` (enum)
- `W3C.WGSL.Scalar` (enum)
- `W3C.WGSL.Source` (struct)
- `W3C.WGSL.Source.Binding` (struct)
- `W3C.WGSL.Source.Item` (enum)
- `W3C.WGSL.Space` (enum)
- `W3C.WGSL.Statement` (enum)
- `W3C.WGSL.Structure` (struct)
- `W3C.WGSL.Structure.Member` (struct)
