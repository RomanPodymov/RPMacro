@freestanding(declaration, names: named(LocationsListScreenId))
public macro generateCurrenciesEnum(name: String, _ cases: [String]) = #externalMacro(
    module: "RPMacroImplementation",
    type: "GenerateCurrenciesEnumMacro"
)
