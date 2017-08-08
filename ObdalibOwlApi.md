_valid for Ontop Version 1_

Ontop OWLAPI
=============

OWL API [1]  is a reference implementation for creating, manipulating, and serializing OWL ontologies. We extended the OWLReasoner interface to support SPARQL query answering.

The recommended way of setting up Ontop as OWL API is through [Maven](Ontopmaven) by declaring the ontop-quest-sesame dependency in `pom.xml`. 

### Ontop as an OWLAPI library

```xml
<dependency>
	<groupId>it.unibz.inf.ontop</groupId>
	<artifactId>ontop-quest-owlapi3</artifactId>
	<version>1.16.1</version>
</dependency>
```

### Tutorials 

+ A step-by-step tutorial is [here](Easy-Tutorial%3A-Using-Ontop-API-from-Eclipse)
+ The sample code is hosted on an separate repository. https://github.com/ontop/ontop-api-examples. It can be imported into Eclipse or IntelliJ directly.

[1] http://owlapi.sourceforge.net/
