import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

public struct URLMacro: ExpressionMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws -> ExprSyntax {
        guard
            let argument = node.arguments.first?.expression,
            let segments = argument.as(StringLiteralExprSyntax.self)?.segments,
            segments.count == 1,
            case .stringSegment(let literalSegment)? = segments.first
        else {
            throw NSError()
        }

        guard let _ = URL(string: literalSegment.content.text) else {
            throw NSError()
        }

        return "URL(string: \(argument))!"
    }
}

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
