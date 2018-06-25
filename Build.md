_valid for Ontop Version 3.0.0-beta-2_

How to build Ontop Bundles
==========================

* Requirements
 * Java 8
 * Maven
 * git
 * [git-lfs](https://git-lfs.github.com/)

* Building Ontop bundles is straightforward: simply invoke `build-release.sh`.

* The `ontop-build/dependencies` submodule may be uninitiated.
If so, you will be asked to run `git submodule init` and `git submodule update`.

* The built bundles are located in `build/distribution/`:
 * `ontop-dist/`: Libraries/scripts to use ontop with the OWLAPI or RDF4J and from the command line.
 * `ontop-protege/it.unibz.inf.ontop.protege-[version].jar`: plugin for Protege 5.x installation files (drop it in Protege’s plugins folder).
 * `ontop-protege/ontop-protege-bundle-[version].zip` : Protege 5.2 bundled with Ontop and JDBC plugins. This is ready to run package, unzip and use the run.sh or run.bat start scripts.
 * `ontop-webapps/`: WAR files required to create a Quest SPARQL end-point webapp. Drop this into the webapps folder of your Servlet server.
 * `ontop-jetty/` : Jetty 9 + RDF4J workbench + Ontop ready to run a SPARQL end-point.
 * `ontop-tomcat/` : Tomcat 8 + RDF4J workbench + Ontop ready to run a SPARQL end-point.
