_valid for Ontop Version 1_

# Proposals

Here we are collecting ideas about new names for Ontop 2.0.

- [ ]  CQIE -> (Datalog)Rule

- [ ]  QuestDB (module, package, class) -> QuestRepository

- [x] MappingAnalyser -> Mapping2DatalogConverter (may be improved)

   - [x] updateTerm(Term term, LookupTable lookupTable) -> renameVariables(Term term, LookupTable lookupTable)

- [ ] Predicate -> FunctionSymbol

- [ ] Function -> CompositeTerm

- [ ] OBDAMappingAxiom (getTargetQuery) -> ? getTargetTerms

- [x] VisitedQuery -> ParsedSQLQuery

  - [x] ParsedSQLQuery (String queryString, boolean unquote) -> ParsedSQLQuery (String queryString, boolean deepParsing) 

  - [x] ParsedSQLQuery (Statement statement, boolean unquote) -> ParsedSQLQuery (Statement statement, boolean deepParsing) 

  - [x] getTableList -> getTables

  - [x] getSubSelectList -> getSubSelects

  - [x] setSelection(SelectionJSQL selection) -> setWhereClause(SelectionJSQL whereClause)

 - [x] getSelection(SelectionJSQL selection) -> getWhereClause(SelectionJSQL whereClause)

- [x] SQLQueryTranslator -> SQLQueryParser

  - [x] constructParser(String query, boolean generateViews) -> parse(query, deeply)

  - [x] constructParserNoView(String query) -> parseShallowly(String query)

  - [x] constructParser(String query) -> parseDeeply(String query)

- [x] TablesNameVisitor -> TableNameVisitor
 
  - [x] getTableList -> getTables

- [x] SubSelectVisitor (getSubSelectList) -> getSubSelects

- [x] SelectionVisitor -> WhereClauseVisitor

  - [x] getSelection -> getWhereClause(Select selectQuery, SelectionJSQL whereClause)

  - [x] setSelection -> setWhereClause(Select selectQuery, SelectionJSQL whereClause)

- [x] LookupTable 

  - [x] private variables: log -> var2NumMap and master -> num2CanonicalVarMap

- [x] MappingAnalyzerTest in quest-owlapi3 -> OBDA2DatalogTest

- [x] MappingAnalyzerTest in obdalib-core -> Mapping2DatalogConverterTest

- [x] removed MappingAnalyzerTest (-> Mapping2DatalogConverterTest ) in quest-test
  
- [ ] Attribute -> Column (or add comments to show that they are equivalent)

- [x] SQLMappingParser -> SQLTableNameExtractor
- [x] ModelIOManager -> OntopNativeMappingParser and OntopNativeMappingSerializer

- [ ] NumericalOperationPredicate -> ArithmeticOperationPredicate

- [x] TypeMapper -> JdbcTypeMapper in obdalib-core

## Native Query Generation

- [ ] NativeQueryGenerator.generateSourceQuery() -> NativeQueryGenerator.generateNativeQuery()
