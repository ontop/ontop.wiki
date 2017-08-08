_valid for Ontop Version 1_

# Exact Mappings

## Background
Exact classes and properties, intuitively describes classes and properties whose elements can be retrieved without the help of the ontology.

Internally Ontop uses the T-mapping technique to compile the ontology reasoning into the mappings. For the concepts with exact mappings, we can construct a more compact set of T-mappings that does not include the inferred additional mappings constructed from the ontology, but use the exact mappings. This will result, after query translation, in fewer unions in the SQL.

## Example

An example usage of Exact Mappings can be found in:

https://github.com/ontop/ontop/blob/develop/quest-owlapi3/src/test/java/it/unibz/krdb/obda/reformulation/owlapi3/TMappingDisablingTest.java
