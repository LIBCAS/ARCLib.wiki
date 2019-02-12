This page lists the instructions for deploying of ARCLib. It is supposed that the external tools mentioned in page *Configuration of environment* are installed and running.

## Building of ARCLib
In case you want to build your own binary of ARCLib, it is required to install these custom Maven repositories special suited for ARCLib:<br>
https://drive.google.com/file/d/1f9STNoBwsXIdwzfMDO9cEgPVWN926Db2/view?usp=sharing

Please follow this guide to add 3rd party JARs to your maven repositories:<br>
https://maven.apache.org/guides/mini/guide-3rd-party-jars-local.html

## SOLR
### Creation/change of core for entities
*NOTE: This guide assumes that the SOLR instance is installed at the path `/var/solr` as a system service named `solr` and there is a privileged user account for SOLR with username:password combination equal to `solr:solr`*

Repeat the folowing process for core entities: `batch`, `ingestIssue`, `job`, `jobRun`, `producerProfile`, `solrref`, `test`, `user`:

If the core entity already exists, first it should be removed in SOLR GUI (*host:***8983/solr/**).

```
sudo systemctl stop solr
sudo su solr
cd /var/solr/data
rm -rf {name of the entity}
cp -r example {name of the entity}
chmod -R 777 {name of the entity}
exit
sudo systemctl start solr
```
In SOLR GUI: *core admin* -> *add core*, fill the following
```
name: {name of the entity}
instanceDir: {name of the entity}
dataDir: data
config: solrconfig.xml
schema: managed-schema
```

### Creation/change of core for ARCLib Xml and ARCLib Xml test
If the core entities already exist, first they should be removed in SOLR GUI.
```
sudo systemctl stop solr
sudo su solr
cd /var/solr/data
rm -rf arclibXml
rm -rf arclib_xml_test
cp -r example arclibXml
cp -r example arclib_xml_test
rm arclibXml/conf/managed-schema
rm arclib_xml_test/conf/managed-schema
exit
```
Copy **schema.xml** and **solrconfig.xml** from project sources folder located at `resources/index/config` to `/var/solr/data/arclibXml/conf/` and `/var/solr/data/arclib_xml_test/conf/`.
```
chown -R solr:solr /var/solr/data/arclibXml/conf/schema.xml /var/solr/data/arclibXml/conf/solrconfig.xml
chown -R solr:solr /var/solr/data/arclib_xml_test/conf/schema.xml /var/solr/data/arclib_xml_test/conf/solrconfig.xml
```

In SOLR GUI: core admin -> add core, fill the following using entity names `arclibXml` and `arclib_xml_test`
```
name: {name of entity}
instanceDir: {name of entity}
dataDir: data
config: solrconfig.xml
schema: schema.xml
```

## Deploying of ARCLib (with DB cleanup)
*Replace {name of user} with the name of the user and {name of jar} with the file name of the jar with the compiled sources of ARCLib, e.g. arclib-1.15.64.jar.*
```
sudo systemctl stop arclib
sudo -u postgres psql postgres
drop database arclib;
create database arclib owner arclib;
\q
sudo cp /home/{name of user}/{file name of jar} /opt/arclib/arclib.jar
sudo systemctl start arclib
```
During startup the system performs the following actions:
- control whether the transfer areas for all producers are available
- schedulling of the automatic updates of format library using PRONOM sever
- clean up of the workspace (only in the staging mode)
- clean up of the database and index and initialization with test data (only in the staging mode)

System has started up properly if the console states `Started Initializer in XYZ seconds`.

## Initializing file format index
When deploying the application for the first time, the file format database should be updated. Admin can do that in Formats section of the GUI.

## Staging server
If the `env:` *staging* property is set, the database is recreated with test data with every service restart. Together with database most of the indexes are recreated, only format indexes are not recreated because of their size. To create/recreate the index to match the database call POST /api/administration/refresh/format and POST /api/administration/refresh/format_definition with Authorization: Bearer *token* header, providing the admin token.