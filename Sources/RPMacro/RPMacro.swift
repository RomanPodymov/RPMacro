import Foundation

@freestanding(expression)
public macro SuperPuper(_ stringLiteral: String) -> URL = #externalMacro(module: "RPMacroImplementation", type: "URLMacro")

@attached(member, names: arbitrary)
public macro GenerateEnumCases(_ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateEnumCasesMacro"
)
