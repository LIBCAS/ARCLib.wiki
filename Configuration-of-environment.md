This page describes the configuration of external tools needed for executing ARCLib. For the detailed instructions for deployment of ARCLib see the page *Setup*.
 
## Database
* download and install **PostgreSQL**
* create user with name `arclib` and password `vuji61oilo`
* create database at url: `jdbc:postgresql://localhost:5432/arclib` with the created user as the owner

## ClamAV

* your local antivirus should be deactivated otherwise it blocks **eicar** test file
* download and install **ClamAV** antivirus (https://www.clamav.net/)
* create **database** folder inside ClamAV folder
* copy **freshclam.conf** from *resources* folder to ClamAV folder
* run **freshclam.exe**
* add **clamscan** command to the PATH variables
* create **CLAMAV** environment variable pointing to *CLAMAV* directory

## DROID

* download **DROID** from http://www.nationalarchives.gov.uk/information-management/manage-information/preserving-digital-records/droid/
* extract archive with the DROID binary and add path to the directory with the binary to *PATH* under environment variable **droid**

## Solr

* download and install **Solr 6.0.1** (https://archive.apache.org/dist/lucene/solr/6.0.1/)
* add **solr** command to the PATH variables
* port **8983** should be available for Solr
* see the GUI of the running instance of SOLR: *host:***8983/**