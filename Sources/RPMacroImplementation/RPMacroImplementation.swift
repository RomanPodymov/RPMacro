import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

enum EnumMacroError: Error {
    case message(String)
}

public struct GenerateEnumCasesMacro: MemberMacro {
    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        guard let args = node.arguments?.as(TupleExprElementListSyntax.self),
              let arrayExpr = args.first?.expression.as(ArrayExprSyntax.self) else {
            throw EnumMacroError.message("Expected an array of string literals")
        }

        let caseNames = arrayExpr.elements.compactMap {
            $0.expression.as(StringLiteralExprSyntax.self)?
                .segments.first?.description
        }

        let cases = caseNames.map { "case \($0)" }.joined(separator: "\n    ")

        let members: DeclSyntax =
        """
        \(raw: cases)
        """

        return [members]
    }
}


public struct GenerateCurrenciesEnumMacro: DeclarationMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        let args = node.arguments.as(TupleExprElementListSyntax.self)
        guard let arrayExpr = args?.first?.expression.as(ArrayExprSyntax.self) else {
            throw EnumMacroError.message("Expected an array of string literals")
        }

        let caseNames = arrayExpr.elements.compactMap {
            $0.expression.as(StringLiteralExprSyntax.self)?
                .segments.first?.description
        }

        let cases = caseNames.map { "case \($0)" }.joined(separator: "\n    ")
        
        return [
            """
            enum LocationsListScreenId: String, CaseIterable {
            \(raw: cases)
            }
            """
        ]
    }
}
