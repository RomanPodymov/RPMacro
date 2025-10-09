@attached(member, names: arbitrary)
public macro GenerateEnumCases(_ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateEnumCasesMacro"
)

@freestanding(declaration, names: named(LocationsListScreenId))
public macro generateCurrenciesEnum(_ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateCurrenciesEnumMacro"
)
