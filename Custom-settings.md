# Application.yml
**Application.yml** is the main configuration file of ARClib. This is the list of the most important configuration parameters together with the preconfigured values.

### Database
**spring.datasource**

- url: `jdbc:postgresql://localhost:5432/arclib`<br>
- username: `arclib`<br>
- password: `vuji61oilo`<br>

**liquibase**

- url: `jdbc:postgresql://localhost:5432/arclib`<br>
- user: `arclib`<br>
- password: `vuji61oilo`<br>

### Solr
**solr**
- endpoint: `http://localhost:8983/solr`<br>

### Deployment mode
- **env**: `staging` - if set to **staging**, the database, index and workspace is refreshed everytime the Arclib system starts, if set to other value, no clean up is performed

### Archival storage
 **archivalStorage**
- api: `http://localhost:8081/api`

**archivalStorage.authorization.bearer**

- read: `eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJkNjdmNGYyMi02NWVmLTQwMDUtOTRjYi1lYTg5MzNjZWRhMzMiLCJuYW1lIjoiYXJjbGliLXJlYWQiLCJhdXQiOlsiUk9MRV9SRUFEIl0sImlhdCI6MTUzMDY5MzY3MiwiZXhwIjoxNTYwNjkzNjcyfQ.DvRCR6SQS8ZjzQ6CIsAIMx2fmopEgN1LmAeVq8PQT2M`<br>
- readWrite: `eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI3ODNkNDIyNC0zZWEyLTQ5N2MtOWEzMC02Nzg3ODg2MTljNDciLCJuYW1lIjoiYXJjbGliLXJlYWQtd3JpdGUiLCJhdXQiOlsiUk9MRV9SRUFEX1dSSVRFIl0sImlhdCI6MTUzMDY5MzQ5NSwiZXhwIjoxNTYwNjkzNDk1fQ.pEroOcl2agtSjv2TSykHOtakgBoZR5MLtPDcZOs1hR0`<br>
- admin: `eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJkZDVhZDJmMC00NDg2LTQ0MjktYTBlNS02NGY3OGRhYTkxOGQiLCJuYW1lIjoiYWRtaW4iLCJhdXQiOlsiUk9MRV9BRE1JTiJdLCJpYXQiOjE1MzM1MTE2ODUsImV4cCI6MTU2MzUxMTY4NX0.GseWdK1CEJ1J8QacXwEz_VX0iez7Fohu-rVX2_LDsCY`<br>

### Mail
**spring.mail**

- host: `smtp.gmail.com`<br>
- port: `465`<br>
- username: `noreplay@inqool.cz`<br>
- password: `blah38espro`<br>
- protocol: `smtp`<br>

**mail.sender**

- email: `noreply@arclib.lib.cas.cz`<br>
- name: `Aplikace Arclib`

### Security
**security.basic**

- authQuery: `/api/user/login` - endpoint for authentization

**security.jwt**

- expiration: `900000` - expiration time in secones for the JWT token

**security.ldap**

- enabled: `true`
- server: `ldap://x.x.x.x:port`
- startTls: `true` - whether the starttls encription is used
- bind.dn: `cn=systemAccountUsername,dc=libj,dc=cas,dc=cz` - dn used by arclib system to search through the LDAP server for users when they logs in
- bind.pwd: `systemAccountPassword`
- user.type: `filter`
- user.search-base: `ou=users,ou=Archive,o=KNAV,dc=libj,dc=cas,dc=cz` - where to search for users of the ARCLib system
- user.filter: `(cn={0})` - attribute of the ldap entry which is used as a short username of the user's dn

Example: User logs in with username *bob*. ARCLib system logs in to the LDAP server with system account and searches at `ou=users,ou=Archive,o=KNAV,dc=libj,dc=cas,dc=cz` for an entry with `cn`=*bob*. Full bob's LDAP dn is: *cn=bob,ou=users,ou=Archive,o=KNAV,dc=libj,dc=cas,dc=cz*

### Paths to folders
**arclib.path**

- workspace: `workspace`<br>
- quarantine: `workspace/quarantine`<br>
- fileStorage: `fileStorage` - this the transfer area for storing of SIP package before the ingestion<br>

### ARCLibXml validation
**arclib.arclibXmlValidator**<br>

- arclibXmlValidationChecks: `classpath:arclibXmlValidationChecks.txt` - file with the list of XPaths to the compulsory elements of ARCLibXml checked during the validation of ARCLibXml<br>
- pathToAipId: `/mets/@OBJID`<br>
- pathToAuthorialId: `/mets/metsHdr/altRecordID[@TYPE='original SIP identifier']`<br>
- pathToSipVersionNumber: `/mets/dmdSec/mdWrap/xmlData/sipVersionNumber`<br>
- pathToPhysicalVersionOf: `/mets/dmdSec/mdWrap/xmlData/sipVersionOf`<br>

### Paths to the XML schemas
**arclib**
- arclibXmlSchema - `classpath:xmlSchemas/arclibXml.xsd`<br>
- metsSchema - `classpath:xmlSchemas/mets.xsd`<br>
- premisSchema `classpath:xmlSchemas/premis-v2-2.xsd`<br>
- sipProfileSchema - `classpath:xmlSchemas/sipProfile.xsd`<br>
- validationProfileSchema -`classpath:xmlSchemas/validationProfile.xsd`<br>

### Path to scripts
- ingestRoutineBatchStartScript: `classpath:batchStart.groovy` - groovy script for starting of a batch (used in the Ingest routines)<br>
- keepAliveUpdateScript: `classpath:keepAliveUpdate.groovy` - groovy script for checking of active editation of ARClibXml at fronted and keeping alive the editation lock at authorial package <br>
- exportRoutineAipExportScript: `classpath:aipExport.groovy` - groovy script for exporting of AIP packages
- exportRoutineXmlExportScript: `classpath:xmlExport.groovy` - groovy script for exporting of XMLs of AIP packages

### Namespaces
- mets: `http://www.loc.gov/METS/`<br>
- arclib: `http://arclib.lib.cas.cz/ARCLIB_XML`<br>
- premis: `info:lc/xmlns/premis-v2`<br>
- oai_dc: `http://www.openarchives.org/OAI/2.0/oai_dc/`<br>
- dc: `http://purl.org/dc/elements/1.1/`<br>
- dcterms: `http://purl.org/dc/terms/`<br>

### Other parameters
**arclib**
- deleteSipFromTransferArea: `true` - if true, the SIP package is deleted from the transfer area after the ingest workflow finished successfully <br>
- aipStoreRetries: `3` - number of retries to store AIP to archival storage <br>
- aipStoreTimeout: `PT1M` - timeout to wait between retries to store AIP to archival storage <br>
- aipSavedCheckRetries: `10` - number of retries to check that AIP was stored successfully to archival storage <br>
- aipSavedCheckTimeout: `PT1M` - timeout to wait between retries to check that AIP was stored sucessfully to archival storage<br>
- keepAliveUpdateTimeout: `10` - minimal interval in which the frontend needs to call keep alive endpoint during the editation of ARCLibXml <br>

# Application.properties
`application.properties` is the configuration file for the test environment of Arclib.