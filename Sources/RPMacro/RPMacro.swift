@attached(member, names: arbitrary)
public macro GenerateEnumCases(_ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateEnumCasesMacro"
)
