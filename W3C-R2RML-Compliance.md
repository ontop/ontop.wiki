_valid for Ontop Version 1_

#### This page describes the state of the [W3C R2RML Compliance tests](http://www.w3.org/2001/sw/rdb2rdf/test-cases/) executed with ontop system.

Currently we are able to execute all the tests, _except_ the ones presented below.

* **D009**
[Generation of triples from foreign key relations](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0009a)

_Reason._ This test produces joint mapping SQL query and the variables in the ontop mapping axiom need to be renamed. 

* **D009** 
[Generation of triples to multiple graphs](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0009b)

_Reason._ Multiple graphs are not supported.

* **D010** 
[Template with table columns with special chars and backslashes](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0010c)

_Reason._ Template uses special characters, which are reserved in ontop for placeholders (such as {} ).

* **D011**
[M to M relation, by using a SQL query](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0011a)

_Reason._ The alias used in the SQL query is the same as the column names in other two tables. Therefore some entries in the lookup table get overwritten. 

* **D014**
[Triplesmaps with rr:inverseExpression, rr:joinCondition, and referencing object maps](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0014c)

_Reason._ _rr:inverseExpression_ and _BNode_ in ontop mapping are currently not supported.

* **D014**
[Three tables, one primary key, one foreign key](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0014c)

_Reason._ The SQL query contains unparsable (at the moment) elements, therefore, ontop cannot extract variable names needed for the mapping construction. 

* **D014**
[Triplesmaps with rr:inverseExpression and rr:joinCondition](http://www.w3.org/2001/sw/rdb2rdf/test-cases/#R2RMLTC0014b)

_Reason._ rr:inverseExpression not supported. Duplicate column names in the produced SQL query.
