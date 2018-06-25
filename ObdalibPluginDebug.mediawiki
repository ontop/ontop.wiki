''valid for Ontop Version 3.0.0-beta-2''

__TOC__


<b>This page describe how to debug the Protege Plugin of Ontop from IntelliJ.<\b>

If you just want to test the plugin (without debugging), you only need to follow the step of building the Protege plugin, and then run Protege as usual:
```console
$ build/distribution/ontop-protege/Protege-[protege-version]/run.sh
```

= Build the Protege plugin =

== Requirements ==

1. Make sure that the JAVA_HOME environment variable is set.
For Mac:
```console
$ vim .bash_profile 
Add this line:  export JAVA_HOME=$(/usr/libexec/java_home)
$ source .bash_profile
```

2. Unzip the protege bundle from the ontop-build-dependencies:
```console
$ cd ontop-build-dependencies
$ unzip protege-[protege-version]-platform-independent.zip -d protege
```
See  [[Build | here]] in case the folder ontop-build-dependencies is empty.

== Procedure ==

<b>Note that every time you modify the code, you need to recompile and build the Ontop distribution as follows.</b>

Suggested procedure:

```console
$ cd client/protege
$ ./build-plugin.sh
```

Alternaltive procedure:

1. Fom the root directory of Ontop, run the script to compile and build Ontop bundles:
```console
$ mvn clean install -DskipTests
```

2. Compile the Ontop Protege plugin jar file:
```console
$ cd client/protege
$ mvn bundle:bundle 
```

3. Copy the generated plugin into the Protege plugin directory:
```console
$ cp target/it.unibz.inf.ontop.protege-[ontop-version].jar ../../build/dependencies/protege/Protege-[protege-version]/plugins/
```
<b>Make sure that there is only one Protege plugin in `build/dependencies/protege/Protege-[protege-version]/plugins/`.</b>


= Debug in IntelliJ =

== Module Setting ==
Add jars from `build/dependencies/protege/Protege-[protege-version]/` to the classpath:

bundles/guava.jar
bundles/logback-classic.jar
bundles/logback-core.jar
bundles/slf4j-api.jar
bin/org.apache.felix.main.jar
bin/protege-launcher.jar

[[attachments/ObdalibPluginDebug/Screenshotpackage.png]]

== Run Configuration ==

* Main Class: <code>org.protege.osgi.framework.Launcher</code>

* VM Options

```
-Xmx500M -Xms200M
-Dlogback.configurationFile=conf/logback.xml
-DentityExpansionLimit=100000000 
-Dfile.encoding=UTF-8 
-XX:CompileCommand=exclude,javax/swing/text/GlyphView,getBreakSpot
```
* Working Directory: directory of Protege

* Use classpath of module: <code>ontop-protege</code>

[[attachments/ObdalibPluginDebug/ScreenshotConfiguration.png]]

== Run / Debug ==

[[attachments/ObdalibPluginDebug/Screenshotdebug.png]]
