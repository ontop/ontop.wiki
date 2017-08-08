_valid for Ontop Version 1_

## OBDA Query File Structure 

Starting from version 1.7 (build 1599), -ontop- introduces a new format of query text file with the extension <tt>.q</tt>.

### Query Group 

This section is used to group a set of query items. The header keyword: <tt>[QueryGroup=\<group name\>]</tt>

For example:
<pre>
[QueryGroup="Basic Query"] @collection [[
[QueryItem="Get all books"]
PREFIX : <http://www.example.org/library#>
select distinct ?book ?title
where {?book a :Book; :title ?title }

[QueryItem="Get all authors"]
PREFIX : <http://www.example.org/library#>
select distinct ?author ?fname ?lname
where {?author a :Author; :firstName ?fname; :lastName ?lname . }
]]

[QueryGroup="Another Queries"] @collection [[
[QueryItem="Get all borrowers which are students"]
PREFIX : <http://www.example.org/library#>
select distinct ?borrower ?book
where { 
   ?borrower :hasBorrowed ?book; :type ?type
   filter ( ?type = 'STUD' ) .
}
]]
</pre>

Notice that the <tt>@collection \[\[ ... \]\]</tt> tag is used to indicate the collection of query items. Also it is possible to create multiple query groups in the same file as shown by the example above.

### Query Item 

This section is used to write the SPARQL query. The header keyword: <tt>[QueryItem=\<query name\>]</tt>

For example:
<pre>
[QueryItem="Get all books"]
PREFIX : <http://www.example.org/library#>
select distinct ?book ?title
where {?book a :Book; :title ?title }

[QueryItem="Get all authors"]
PREFIX : <http://www.example.org/library#>

select distinct ?author ?fname ?lname

where {
   ?author a :Author; 
           :firstName ?fname; 
           :lastName ?lname .
}

[QueryGroup="Another Queries"] @collection [[
[QueryItem="Get all borrowers which are students"]
PREFIX : <http://www.example.org/library#>
select distinct ?borrower ?book
where { 
   ?borrower :hasBorrowed ?book; :type ?type
   filter ( ?type = 'STUD' ) .
}
]]
</pre>

Notice that after the <tt>[QueryItem=\<...\>]</tt> header keyword, users are free to write the query and the system will read the input using exactly the same words, including empty spaces and newlines (in verbatim). The example above shows two individual queries and one query group with one member.

Go to [OBDA and Q File Formats](https://github.com/ontop/ontop/wiki/ObdaFileFormats) to learn more about file formats employed by -ontop-. 
