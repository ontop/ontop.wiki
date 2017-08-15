_valid for Ontop Versions 1 and 3_

Teiid installation
==================

According to its website, http://teiid.jboss.org/,

> Teiid is a data virtualization system that allows applications to use data from multiple, heterogeneous data stores.

Teiid can thus be used to federate heterogeneous RDBMS behind one JDBC interface. This is its most common usage with Ontop.


To install it, in August 2017, you need to download the following components:
  - *JBoss AS/Wildfly application server with Teiid Runtime:* 9.3.2 With Wildfly/Console (http://teiid.jboss.org/downloads/, you may need to register as a developer before downloading it).
  - Teiid Designer: 11.0.0
  - *IDE*: Eclipse Neon or later
  - Java 1.8


Step 1: Install the Teiid designer
-----------------------------------
- Open Eclipse (Neon or later)
- Launch the Help > Install New Software action
- Add the following update site URLs but DO NOT install them. Various dependent plugins required for Teiid Designer will be installed as needed. Make sure “Contact all update sites during install to find required software” is checked.  
   - http://download.jboss.org/jbosstools/targetplatforms/jbtistarget/4.4.1.CR1/jbtis/REPO
   - http://download.jboss.org/jbosstools/neon/stable/updates/
- Install Teiid Designer 11.0 via update site:  
   - http://download.jboss.org/jbosstools/updates/release/neon/integration-stack/teiiddesigner/11.0.0.Final/
- Click Install button and continue through restarting Eclipse



Step 2: Set up the JBoss AS/Wildfly application server with Teiid support
---------------------------------------------------------------

 - Download and unzip JBoss AS/Wildfly with Teiid Runtime
 - Create an admin user: `$YOUR_JBOSS_DIR/bin/add-user.sh`
    - Type: management user
    - Realm: ManagementRealm
    - Username: admin
    - Password: admin1664!
 - Create an application user:
    - Type: Application user
    - Realm: ApplicationRealm
    - Username: user
    - Password: user1664!
 - No need to run the application server here, we will do from the Teiid designer interface.
   However, just in case, the command to run it is the following:
   `./standalone.sh --server-config=standalone-teiid.xml`

Step 3: Follow the BookFederation tutorial
------------------------------------------
See [[BookFederationTutorial]].

Some tips:
  - If you have access to the Unibz network, you can use the following MYSQL database
    for accessing the books database: `jdbc:mysql://10.7.20.39/books` (fish/fish)
  - If you use H2 (eg. for the bookstores db), please make sure to provide a non-empty password. You may need to create a new user: `CREATE USER TEST PASSWORD 'test' ADMIN;`.


Configuration tips
------------------

### Augment heap size

In the file  `$YOUR_JBOSS_DIR/bin/standalone.conf`, change the line

    JAVA_OPTS="-Xms1303m -Xmx1303m -XX:MaxPermSize=256m -Djava.net.preferIPv4Stack=true"

into (for example)

    JAVA_OPTS="-Xms6000m -Xmx6000m -XX:MaxPermSize=256m -Djava.net.preferIPv4Stack=true"

### Augment the number of active plans

If you run complex queries, you might need to augment the number of active plans. If not, Teiid might block [(see this forum question)](https://developer.jboss.org/message/916361).

For changing parameters of Teiid (or any other application managed by the JBoss AS), you need to use the CLI client to connect to the Application Server. 

    $YOUR_JBOSS_DIR/bin/jboss-cli.sh
    
Then connect the local server

    connect
    
Read the attribute value

    subsystem=teiid:read-attribute(name=max-active-plans)

You will then see

    {
      "outcome" => "success",
      "result" => 20
    }

Change the value

    /subsystem=teiid:write-attribute(name=max-active-plans, value=40)

You then need to reboot the application server

    reload

## Log configuration
For logging the queries Teiid sends to the source DBs, you need to set `org.teiid.CONNECTOR` to the `DEBUG` level.

How to do this? Go to [your Application Server admin interface](http://localhost:9990/console/App.html#logging)
in `Profile/Core/Logging/Core Categories` and add a `logger category`. 
