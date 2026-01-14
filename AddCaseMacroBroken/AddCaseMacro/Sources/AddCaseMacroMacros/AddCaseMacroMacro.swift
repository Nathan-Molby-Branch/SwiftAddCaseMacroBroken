import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

/// Implementation of the `@AddCase` attached macro.
/// When attached to an enum, it injects `case addedCase` as a member.
public struct EnumAddCaseMacro: MemberMacro {
    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        // Ensure the declaration is an enum; otherwise, emit a diagnostic and do nothing.
        guard declaration.is(EnumDeclSyntax.self) else {
            throw CustomError.message("Can only be attached to an enum")
        }

        return ["case addedCase"]
    }
}

enum CustomError: Error { case message(String) }

@main
struct EnumAddCaseMacroPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        EnumAddCaseMacro.self,
    ]
}
