This page lists the instructions for deploying of ARCLib. It is supposed that the external tools mentioned in page *Configuration of environment* are installed and running.

## Building of ARCLib
In case you want to build your own binary of ARCLib, it is required to install these custom Maven repositories special suited for ARCLib:<br>
https://drive.google.com/file/d/1f9STNoBwsXIdwzfMDO9cEgPVWN926Db2/view?usp=sharing

Please follow this guide to add 3rd party JARs to your maven repositories:<br>
https://maven.apache.org/guides/mini/guide-3rd-party-jars-local.html

## SOLR
### Creation of collections
**NOTE:** This guide assumes that the SOLR instance is installed at the path `/var/solr` as a system service named `solr` and there is a privileged user account for SOLR. Also the configset directory located in solr/server/solr should contain predefined configsets: https://drive.google.com/open?id=1lK573qxM9GL2alARYpml2cOktmtAohyM

```
sudo systemctl stop solr
sudo su solr
cd /var/solr/data
solr delete -c arclibDomainC
solr delete -c formatC
solr delete -c formatDefinitionC
solr delete -c ingestIssueC
solr delete -c arclibXmlC
solr create -c arclibDomainC -d arclib-managed
solr create -c formatC -d arclib-managed
solr create -c formatDefinitionC -d arclib-managed
solr create -c ingestIssueC -d arclib-managed
solr create -c arclibXmlC -d arclib-arclibXmlC-schema
sudo systemctl start solr
```

### Updating schema.xml
To update schema.xml of arclibXmlC collection:
 * update the schema.xml in configsets folder (arclib-arclibXmlC-schema)
 * `solr/server/scripts/cloud-scripts/zkcli.sh -cmd upconfig -zkhost localhost:9983 -collection arclibXmlC -confname arclib-arclibXmlC-schema -confdir solr/server/solr/configsets/arclib-arclibXmlC-schema/conf`
 * POST http://localhost:8983/solr/admin/collections?action=RELOAD&name=arclibXmlC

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