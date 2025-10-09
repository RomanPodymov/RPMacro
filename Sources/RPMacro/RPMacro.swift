@freestanding(declaration, names: named(LocationsListScreenId))
public macro generateCurrenciesEnum(_ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateCurrenciesEnumMacro"
)
