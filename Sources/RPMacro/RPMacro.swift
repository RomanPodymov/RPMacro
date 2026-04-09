@freestanding(declaration, names: arbitrary)
public macro generateEnum(name: String, _ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateEnumMacro"
)
