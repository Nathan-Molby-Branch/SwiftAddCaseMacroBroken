// The Swift Programming Language
// https://docs.swift.org/swift-book

/// An attached macro that, when applied to an enum, adds a new case named `addedCase`.
/// Usage:
///
///     @AddCase
///     enum MyEnum { }
///
/// expands to include:
///
///     case addedCase
@attached(member, names: named(addedCase))
public macro AddCase() = #externalMacro(module: "AddCaseMacroMacros", type: "EnumAddCaseMacro")
