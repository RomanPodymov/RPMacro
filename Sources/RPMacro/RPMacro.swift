import Foundation

@freestanding(expression)
public macro SuperPuper(_ stringLiteral: String) -> URL = #externalMacro(module: "RPMacroImplementation", type: "URLMacro")
