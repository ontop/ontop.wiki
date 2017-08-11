# Easy Tutorial: Using Ontop version 3 and Protege

1. Set up a database. You can download a <a href="https://sourceforge.net/projects/ontop4obda/files/sample-data/h2-ontop-20160114.zip">pre-bundled H2 server</a> and run it in your memory (<code>h2.bat</code> file on Windows, and <code>sh h2.sh</code> command from terminal on Linux/Mac). Alternatively, you can install your own database server, create a <code>books</code> database and populate it using the <a href="https://github.com/ontop/ontop/wiki/attachments/BookTutorial/books.sql">SQL script</a>. 

2. <a href="https://sourceforge.net/projects/ontop4obda/files/">Download Protege bundled with -ontopPro- </a>. Then run Protege (<code>run.bat</code> file on Windows, and <code>sh run.sh</code> command from terminal on Linux/Mac). Note that Java 8 is required.

3. Create and save an ontology (about books): specify a URI, for instance `http://my.org/books` : 

[[attachments/EasyTutorialProtege/img01.png]]

Create two concepts, e.g., <code>Book</code> and <code>Writer</code>, an object property, e.g., <code>writtenBy</code>, and two data properties, e.g., <code>bookTitle</code> and <code>personName</code>.

4. Add tabs <code>Ontop Mappings</code> and <code>Ontop SPARQL</code> in the menu <code>Window -> Tabs -> ..</code> <br/>
Go to the <code>Ontop Mappings</code> tab and add a new data source filling the required parameters. 

[[attachments/EasyTutorialProtege/img02v3.png]]

If you are running the H2 database, fill the fields as follows:

* Connection URL: <code>jdbc:h2:tcp://localhost/./books</code>
* Database Username: <code>sa</code>
* Database Password: <code></code>(leave the password empty and note, the password is stored uncrypted in the .properties file)
* Driver class: <code>org.h2.Driver</code>

Then add a <a href="https://github.com/ontop/ontop/wiki/ObdalibPluginJDBC">JDBC driver</a> for H2 databases in <code>Preferences -> JDBC Drivers</code>:

* Description: <code>h2 jdbc driver</code> (you can give any name)
* Class Name: <code>org.h2.Driver</code>
* Driver File (jar): <code>.../h2folder/h2-1.4.190.jar</code> (the path to the jar file in the H2 folder) 

If you are using a different database server, refer to <a href="https://github.com/ontop/ontop/wiki/ObdalibPluginJDBC">this page</a> for more information on how to configure a data source (you will need a different <code>Connection URL</code>, <code>Driver class</code> and a different JDBC driver for database systems different from H2). 

Now you can test connection.

5. The relational schema of the <code>books</code> database is as follows:

[[attachments/EasyTutorialProtege/img03.png]]

6. Switch to the <code>Mapping manager</code> tab, select the datasource you added, and create the following  mapping:

Target <code>:book{bk_code} a :Book ;  :bookTitle {bk_title} .</code>

Source <code>select "bk_code", "bk_title" from "tb_books"</code>

[[attachments/EasyTutorialProtege/img04.png]]

Note that here, <code>:</code> denotes the default prefix (the URI of your ontology), <code>a</code> is a predefined alias for the predicate <code>rdf:type</code>, <code>Book</code> is a concept name in our ontology (hence <code>:Book</code> is the URI of that concept). The triple <code>:book{bk_code} a :Book</code> asserts that the individuals identified by the string <code>:book{bk_code}</code> are instances of the concept <code>Book</code>. Moreover, <code>:bookTitle</code> is a data property in our ontology. More information about the mapping syntax can be found <a href="https://github.com/ontop/ontop/wiki/Turtlesyntax">here</a>.

7. Now you can test your mapping. Switch to the <code>ontop SPARQL</code> tab, create a new query and call it Booktitles. In the <code>Query Editor</code> field write the query: 

	<code>PREFIX : \<http://my.org/books#></code><br/>
	<code>SELECT * WHERE {?book a :Book; :bookTitle ?title}</code>

Then click on <code>Save Changes</code>, select the Quest reasoner and start it. Finally, execute your query. The result should look as follows:

[[attachments/EasyTutorialProtege/img05.png]] 

Pay attention to your prefix. You can attach your default prefix by clicking on <code>Attach Prefixes</code>.

8. You can now extend your ontology and add other mappings so that you can reason about books, authors, book genres, editors, and ask complex queries, for instance, retrieve all authors and publication date of books with genre Horror.
