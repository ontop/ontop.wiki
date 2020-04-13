# Ontop Command Line Interface


Ontop ships a shell script (`ontop` for *nix)  and a bat file (`ontop.bat` for Windows) exposing the core functionality and several utilities through the command line interface. It is an easy way to get the system quickly set-up, tested for correct execution, and querying or materializing as needed. 

* [Setup](#setup-ontop-cli)
* [ontop query](#ontop-query)
* [ontop materialize](#ontop-materialize)
* [ontop mapping](#ontop-mapping)
* [ontop bootstrap](#ontop-bootstrap)

## Setup Ontop CLI

First, you have to download `ontop` latest distribution file from our [download page](https://sourceforge.net/projects/ontop4obda/files/).
Unzip it in a folder. Open the command line terminal and cd to that folder.
For Windows use the `ontop.bat` file, for Linux and OS X use the `ontop` file.


```
usage: ontop <command> [ <args> ]

Commands are:
    bootstrap     Bootstrap ontology and mapping from the database
    help          Display help information
    materialize   Materialize the RDF graph exposed by the mapping and the OWL ontology
    query         Query the RDF graph exposed by the mapping and the OWL ontology
    mapping       Manipulate mapping files

See 'ontop help <command>' for more information on a specific command.
```

### jdbc configuratoin

For jdbc drivers, you will need to manually download them and put them into the `jdbc` directory.

### PATH

Consider putting the directory of ontop to your `PATH`.

### Property file
Most commands below require or accept as input a property file.
This is where you will specify the JDBC connection parameters.
A basic property file template can be found [here](/ontop/ontop/wiki/attachments/propertyFiles/basic.properties).
## `ontop query`

The `ontop query` command is designed for users to be able to test their system quickly using the command line utilities. 
You can use them if you already have a scenario test case including:
* the ontology (owl) and the mappings (obda or R2RML) files,
* a working database to connect to,
* a SPARQL query file

The `ontop query` command helps you to set up the system, run the query from the query string file over it, and get the results either in output file or terminal output. What the script actually does is to set up Ontop using the owl and the mapping file, parses the query from the file and executes it over the created instance of Ontop.

Note that `ontop query` is NOT intended to be used in production and for benchmarking purposes. Most of its execution time is dedicated to offline tasks like DB metadata extraction and mapping processing. Query answering (i.e. answering the SPARQL query) takes usually much less time. For production and benchmarking purposes, please consider deploying Ontop as a SPARQL endpoint.

```
$ ./ontop help query
NAME
        ontop query - Query the RDF graph exposed by the mapping and the OWL
        ontology

SYNOPSIS
        ontop query [ --disable-reasoning ] [ --enable-annotations ]
                {-m | --mapping} <mapping file> [ {-o | --output} <output> ]
                {-p | --properties} <properties file>
                {-q | --query} <queryFile>
                [ {-t | --ontology} <ontology file> ]

OPTIONS
        --disable-reasoning
            disable OWL reasoning. Default: false

        --enable-annotations
            enable annotation properties defined in the ontology. Default:
            false

        -m <mapping file>, --mapping <mapping file>
            Mapping file in R2RML (.ttl) or in Ontop native format (.obda)

        -o <output>, --output <output>
            output file (default)

        -p <properties file>, --properties <properties file>
            Properties file

        -q <queryFile>, --query <queryFile>
            SPARQL SELECT query file

        -t <ontology file>, --ontology <ontology file>
            OWL ontology file
```

### Example 1. 

Execute a SPARQL query using Ontop mapping.

```
$  ./ontop query -m /Users/xiao/obda/univ-benchQL.obda \
  -t /Users/xiao/obda/univ-benchQL.owl \
  -q /Users/xiao/obda/q1.txt \
  -p /Users/xiao/obda/univ-benchQL.properties	

x
<http://www.Department0.University0.edu/GraduateStudent44>
<http://www.Department0.University0.edu/GraduateStudent101>
<http://www.Department0.University0.edu/GraduateStudent124>
<http://www.Department0.University0.edu/GraduateStudent142>
```

### Example 2. 

Execute a SPARQL query using R2RML mapping and output the query result to a file.
```
$ ./ontop query -m /Users/xiao/obda/univ-benchQL.ttl \
 -t /Users/xiao/obda/univ-benchQL.owl \
 -o /tmp/q1.csv \
 -q /Users/xiao/obda/q1.txt \
 -p /Users/xiao/obda/univ-benchQL.properties	

$ cat /tmp/q1.csv
x
<http://www.Department0.University0.edu/GraduateStudent44>
<http://www.Department0.University0.edu/GraduateStudent101>
<http://www.Department0.University0.edu/GraduateStudent124>
<http://www.Department0.University0.edu/GraduateStudent142>
```

## ontop materialize

The second option is the '''materialization utility''', it does not need any query file, but instead, needs the user to specify a format in which he/she wants the output (either to terminal or output file). Materialization is helpful when you want to generate RDF data out of your database, using the provided mappings. This utility will take all the triples that the mapping can produce from the data source, and write it to the output. For very large datasets, producing the output might take some time. The user can choose between three output formats: Turtle, N3 or RDF/XML. 

```
$ ./ontop help materialize
NAME
        ontop materialize - Materialize the RDF graph exposed by the mapping
        and the OWL ontology

SYNOPSIS
        ontop materialize [ --disable-reasoning ] [ --enable-annotations ]
                [ {-f | --format} <outputFormat> ]
                {-m | --mapping} <mapping file> [ --no-streaming ]
                [ {-o | --output} <output> ]
                {-p | --properties} <properties file> [ --separate-files ]
                [ {-t | --ontology} <ontology file> ]

OPTIONS
        --disable-reasoning
            disable OWL reasoning. Default: false

        --enable-annotations
            enable annotation properties defined in the ontology. Default:
            false

        -f <outputFormat>, --format <outputFormat>
            The format of the materialized ontology. Default: rdfxml

            This options value is restricted to the following set of values:
                rdfxml
                turtle
                ntriples

        -m <mapping file>, --mapping <mapping file>
            Mapping file in R2RML (.ttl) or in Ontop native format (.obda)

        --no-streaming
            All the SQL results of one big query will be stored in memory. Not
            recommended. Default: false.

        -o <output>, --output <output>
            output file (default) or prefix (only for --separate-files)

        -p <properties file>, --properties <properties file>
            Properties file

        --separate-files
            generating separate files for different classes/properties. This is
            useful for materializing large OBDA setting. Default: false.

        -t <ontology file>, --ontology <ontology file>
            OWL ontology file
```

Example:

```
$ /.ontop materialize -m exampleBooks.ttl \
 -f turtle -o materializedBooks.ttl \
 -p books.properties
```
## ontop mapping

```
$ ./ontop help mapping
NAME
        ontop mapping - Manipulate mapping files

SYNOPSIS
        ontop mapping { pretty-r2rml | to-obda | to-r2rml | v1-to-v3 } [--]
                [cmd-options]

        Where command-specific options [cmd-options] are:
            pretty-r2rml: {-i | --input} <input.ttl> {-o | --output}
                    <pretty.ttl>
            to-obda: {-i | --input} <mapping.ttl> [ {-o | --output} <mapping.obda> ]
            to-r2rml: [ {-t | --ontology} <ontology.owl> ] {-i | --input}
                    <mapping.obda> [ {-o | --output} <mapping.ttl> ]
            v1-to-v3: [ --simplify-projection ] {-m | --mapping} <mapping file>
                    [ --overwrite ] [ {-o | --output} <mapping.obda> ]

        See 'ontop help mapping <command>' for more information on a specific command.
```

###  `ontop mapping to-r2rml`

```
$ ./ontop help mapping to-r2rml
NAME
        ontop mapping to-r2rml - Convert ontop native mapping format (.obda) to
        R2RML format

SYNOPSIS
        ontop mapping to-r2rml {-i | --input} <mapping.obda>
                [ {-o | --output} <mapping.ttl> ] [ {-t | --ontology} <ontology.owl> ]

OPTIONS
        -i <mapping.obda>, --input <mapping.obda>
            Input mapping file in Ontop native format (.obda)

        -o <mapping.ttl>, --output <mapping.ttl>
            Output mapping file in R2RML format (.ttl)

        -t <ontology.owl>, --ontology <ontology.owl>
            OWL ontology file
```
### `ontop mapping to-obda`

```
$ ./ontop help mapping to-obda
NAME
        ontop mapping to-obda - Convert R2RML format to ontop native mapping
        format (.obda)

SYNOPSIS
        ontop mapping to-obda {-i | --input} <mapping.ttl>
                [ {-o | --output} <mapping.obda> ]

OPTIONS
        -i <mapping.ttl>, --input <mapping.ttl>
            Input mapping file in R2RML format (.ttl)

        -o <mapping.obda>, --output <mapping.obda>
            Output mapping file in Ontop native format (.obda)
```

###  `ontop mapping pretty-r2rml`

```
$ ./ontop help mapping pretty-r2rml
NAME
        ontop mapping pretty-r2rml - prettify R2RML file using Jena

SYNOPSIS
        ontop mapping pretty-r2rml {-i | --input} <input.ttl>
                {-o | --output} <pretty.ttl>

OPTIONS
        -i <input.ttl>, --input <input.ttl>
            Input mapping file in Ontop native format (.obda)

        -o <pretty.ttl>, --output <pretty.ttl>
            Input mapping file in Ontop native format (.obda)
```

## ontop bootstrap

```
$ ./ontop help bootstrap
NAME
        ontop bootstrap - Bootstrap ontology and mapping from the database

SYNOPSIS
        ontop bootstrap [ {-b | --base-iri} <base IRI> ]
                {-m | --mapping} <mapping file>
                {-p | --properties} <properties file>
                [ {-t | --ontology} <ontology file> ]

OPTIONS
        -b <base IRI>, --base-iri <base IRI>
            base uri of the generated mapping

        -m <mapping file>, --mapping <mapping file>
            Mapping file in R2RML (.ttl) or in Ontop native format (.obda)

        -p <properties file>, --properties <properties file>
            Properties file

        -t <ontology file>, --ontology <ontology file>
            OWL ontology file
```

## Ontop preferences
See [here](https://github.com/ontop/ontop/wiki/Ontop-Preferences#configure-ontop-from-command-line) how to set other Ontop preferences if necessary.
