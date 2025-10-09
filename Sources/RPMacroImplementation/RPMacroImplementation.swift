import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

enum EnumMacroError: Error {
    case message(String)
}

public struct GenerateCurrenciesEnumMacro: DeclarationMacro {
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

        let enumName = getStringLiteralValue(expr)
        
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

func getStringLiteralValue(_ expr: ExprSyntax) -> String {
    guard let stringLiteral = expr.as(StringLiteralExprSyntax.self) else {
        return ""
    }

    return stringLiteral.segments.first?.description ?? ""
}
