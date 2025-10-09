import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

enum EnumMacroError: Error {
    case message(String)
}

public struct GenerateEnumMacro: DeclarationMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        let args = node.arguments.as(TupleExprElementListSyntax.self)
        
        guard let expr = args?.first?.expression else {
            throw EnumMacroError.message("No name")
        }
        
        guard let arrayExpr = args?.last?.expression.as(ArrayExprSyntax.self) else {
            throw EnumMacroError.message("Expected an array of string literals")
        }

        let enumName = expr.as(StringLiteralExprSyntax.self).flatMap { stringLiteral in
            stringLiteral.segments.first?.description
        } ?? ""
        
        let caseNames = arrayExpr.elements.compactMap {
            $0.expression.as(StringLiteralExprSyntax.self)?
                .segments.first?.description
        }

        let cases = caseNames.map { "case \($0)" }.joined(separator: "\n    ")
        
        return [
            """
            enum \(raw: enumName) 
            {
                \(raw: cases)
            }
            """
        ]
    }
}
