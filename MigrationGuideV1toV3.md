# Migration Guide from Ontop v1 to V3

Changed Behaviours:
* JDBC connection information is stored in a separate properties file
* Fully qualified columns (table.column) are not allowed in the target part of the mapping language. One has to explicitly create an alias (e.g. table.column AS table_column) and use the alias in the target. (complying with R2RML)
* The rules for datatype type inference and checking are changed. Now we use only mapping and database to infer the datatypes (complying with R2RML), and the (range axioms) in the ontologies to check the compatibility (complying with OWL).

## Ontop Java API
The OWLAPI and RDF4J API bindings of Ontop API have been redesigned.
Packages structure has been completely refactored  (see examples: https://github.com/ontop/ontop-api-examples)

## Protege
Small changes have been done on Protege GUI
you can follow the [[ Easy Tutorial | EasyTutorialOntopv3AndProtege]] for the first steps.

## Update mapping from ontop v1 to v3

Mapping files have changed and they need to be adapted so that they will work properly into version 3.
The main differences to consider while switching from v1 to v3 are:
* Ontop native OBDA files do not contain anymore information about the datasource. The JDBC connection info is now stored into a separate properties file.
* Fully qualified column names (e.g `table1.col1`) are not accepted anymore as reference into the mapping. An alias should be used instead. (e.g `table1.col1` AS `alias_t1_c1`)
* The rules for datatype type inference and checking are changed. Now we use only mapping and database to infer the datatypes (complying with R2RML), and the (range axioms) in the ontologies to check the compatibility (complying with OWL).

We provide some tools to help with the conversion of the mapping. Further manual changes could be necessary .

* [Use ontop cli](#ontop-command-line-interface) (handle fully qualified names and datasource extraction)
* [Use Protege](#protege-1) (handle datasource extraction)

### Ontop Command Line Interface

Ontop ships a shell script (`ontop` for *nix)  and a bat file (`ontop.bat` for Windows) exposing the core functionality and several utilities through the command line interface. 

* [Setup](#setup-ontop-cli)
* [ontop v1-to-v3](#ontop-mapping-conversion)

### Setup Ontop CLI

First, you have to download `ontop` latest distribution file from our [download page](https://sourceforge.net/projects/ontop4obda/files/).
Unzip it in a folder. Open the command line terminal and cd to that folder.
For Windows use the `ontop.bat` file, for Linux and OS X use the `ontop` file.


```
usage: ontop <command> [ <args> ]

Commands are:
    --version     Show version of ontop
    bootstrap     Bootstrap ontology and mapping from the database
    help          Display help information
    materialize   Materialize the RDF graph exposed by the mapping and the OWL ontology
    query         Query the RDF graph exposed by the mapping and the OWL ontology
    validate      Validate Ontology and Mappings
    mapping       Manipulate mapping files

See 'ontop help <command>' for more information on a specific command.
```

* jdbc configuration

For jdbc drivers, you will need to manually download them and put them into the `jdbc` directory.

* PATH

Consider put the directory of ontop to your `PATH`.

* Ontop mapping conversion
```
usage: ontop mapping v1-to-v3

NAME
        ontop mapping v1-to-v3 - Clean mapping file (from Ontop v1) to be
        readable by Ontop v3.
        You may still need to manually adjust the converted files.
        It does the following jobs at our best effort:
        (1) for Ontop native OBDA files, it extracts the jdbc connection info
        into a separate properties file
        (2) for both Ontop native and R2RML files, for each full qualified
        columns (e.g `table1.col1`), it generates an alias (e.g `table1.col1 AS
        table1_col1`

SYNOPSIS
        ontop mapping v1-to-v3 {-m | --mapping} <mapping file>
                [ {-o | --output} <mapping.obda> ] [ --overwrite ]
                [ --simplify-projection ]

OPTIONS
        -m <mapping file>, --mapping <mapping file>
            Mapping file in R2RML (.ttl) or in Ontop native format (.obda)

        -o <mapping.obda>, --output <mapping.obda>
            Output mapping file in R2RML (.ttl) or in Ontop native format
            (.obda)

        --overwrite
            Overwrite the mapping file given as input

        --simplify-projection
            Replace projection with * whenever possible in SQL queries

```

## Protege
Load your current ontology and ontop native mapping file into Protege. 
The file should still be loaded correctly. 
Saving for the first time, the datasource info will be extracted from the mapping file and it will be stored into an external .properties file.

Example of properties file
```
jdbc.name = ConncectionName
jdbc.url = jdbc:database://localhost:port/dbName
jdbc.user = dbUser
jdbc.password = dbPassword
jdbc.driver = org.postgresql.Driver
```
