_valid for Ontop Version 1_

Ontop can be used as SPARQL end-point by running [[Sesame Workbench|http://rdf4j.org/sesame/2.8/docs/articles/workbench.docbook?view]]. The ways to run Ontop as SPARQL end-point are remarked [[here|https://github.com/ontop/ontop/wiki/ObdalibQuestSesameInstall]]. Accessing Ontop end-point with [[Twinkle|http://www.ldodds.com/projects/twinkle/]] SPARQL Query tool is explained as following:

1. First of all we need to add a new repository to Sesame Workbench.
   * <tt>Repositories -> New Repository</tt>
   * Give a name and id to the new repository.

     [[attachments/AccessOntopWithTwinkle/sesame-workbench-1.png]]

   * Add the ontology and the mapping file to repository.
    
     [[attachments/AccessOntopWithTwinkle/sesame-workbench-2.png]]

     Then we can see the new repository on the repository list.

     [[attachments/AccessOntopWithTwinkle/sesame-workbench-3.png]]

2. At the second step; 
  * download Twinkle from [[here|http://www.ldodds.com/projects/twinkle/]] and add Ontop end-point as a remote    service to <tt>etc/config.n3</tt> file.
   <pre>&lt;http://localhost:8080/openrdf-sesame/repositories/1&gt; a sources:Endpoint
        ; rdfs:label "Ontop end-point".
   </pre>
   After adding Ontop end-point we can see it at the <tt>Remote Services</tt> list.

      [[attachments/AccessOntopWithTwinkle/twinkle-1.png]]
 * Click the <tt>Ontop end-point</tt> item on the <tt>Remote Services</tt> list.  Now we are ready to test it with the following query:

   <pre>PREFIX : &lt;http://meraka/moss/exampleBooks.owl#&gt; 
SELECT ?x ?y ?name
WHERE {?x a :Book; :title ?y; :writtenBy ?z. ?z :name ?name.}</pre>
   [[attachments/AccessOntopWithTwinkle/twinkle-2.png]]
