This page provides instructions to install and set up ARCLib on Debian-like systems (including Ubuntu). This is not officially supported guide and should be considered as an complementary to the [official System Setup](system-setup). The information bellow can be outdated and is provided without warranty. However, it could be helpful for Debian-like system administrators. 

These instructions are summarized "one command per line" at the end of this document.

Tested on: Debian 10



# Basic dependencies

## Git

Git will be used in the instructions bellow.

```console
root@arclib:~# aptitude install git`
```

## Java

Java 11 is required. Maven is required. Java 11 is default in Debian 10. 

```console
root@arclib:~# aptitude install default-jdk
root@arclib:~# aptitude install maven`
```

## Database

PostgreSQL is required, default (version 11) works properly. 

```console
root@arclib:~# aptitude install postgresql
root@arclib:~# systemctl start postgresql
root@arclib:~# systemctl enable postgresql
```

## ClamAV

```console
root@arclib:~# aptitude install clamav
```

## DROID

DROID is not a part of official Debian repo, will be installed manually:

```console
root@arclib:~# mkdir /opt/droid-6.5 && cd /opt/droid-6.5
root@arclib:~# wget https://github.com/digital-preservation/droid/releases/download/droid-6.5/droid-binary-6.5-bin.zip
root@arclib:~# unzip droid-binary-6.5-bin.zip
root@arclib:~# cd /opt && ln -s droid-6.5/ droid && ln -s /opt/droid/droid.sh /usr/local/bin/droid.sh && ln -s /opt/droid/droid.sh /usr/local/bin/droid
```

## Solr
 
ARClib required Solr 7.7.3, will be installed manually:

```console
root@arclib:~# cd /opt
root@arclib:~# wget https://archive.apache.org/dist/lucene/solr/7.7.3/solr-7.7.3.tgz
root@arclib:~# tar -xvf solr-7.7.3.tgz
root@arclib:~# adduser solr
root@arclib:~# chown -R solr:solr solr-7.7.3
root@arclib:~# ln -s solr-7.7.3 solr
root@arclib:~# usermod -d /opt/solr/server/solr solr
```
Initial setup of Solr is needed, Solr have to run in cloud mode, this can be done this way (when prompt, defaults can be chosen):

```console
root@arclib:~# su - solr
solr@arclib:~$ cd /opt/solr
solr@arclib:~$ ./bin/solr -e cloud
```

The Solr server is then started in cloud mode.


## LDAP

Users (including administrator) must be stored in LDAP. If you don't have LDAP server, you need to install and set up local one:

```console
root@arclib:~# aptitude install slapd ldap-utils
```

Debian would ask to set up admin user (including _ldappassword_ which will be needed later), who can be used also for testing purposes in ARCLib. You can check the database using `slapcat`.
Creating users etc. are beyond the scope of this guide.
 
## Yarn, NodeJS

Yarn is not in standard repos, also need NodeJS. Both needed for ARCLib GUI.

```console
root@arclib:~# curl -sL https://deb.nodesource.com/setup_14.x | bash -
root@arclib:~# apt-get install -y nodejs
root@arclib:~# curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | apt-key add -
root@arclib:~# echo "deb https://dl.yarnpkg.com/debian/ stable main" | tee /etc/apt/sources.list.d/yarn.list
root@arclib:~# aptitude update
root@arclib:~# aptitude install yarn
```
## Apache HTTP server

Apache HTTP server (or any kind of HTTP server) is needed by GUI. 

```console
root@arclib:~# aptitude install apache2
```
## Archival Storage

See next chapter.


# Archival Storage

Archival storage is a required "module" for the ARCLib and serves as a kind of clever database backend for storing ingested packages. 
The system user _arclib_ will be created firstly, later it will be used for ARCLib too. When creating, set defaults (e.g. /home/arclib).
See [the official documentation.](https://github.com/LIBCAS/ARCLib-Archival-Storage/wiki).

```console
root@arclib:~# adduser arclib
root@arclib:~# mkdir -p /opt/ais/archival-storage
root@arclib:~# mkdir -p /opt/ais/logs
root@arclib:~# mkdir -p /opt/ais/archival-storage/tmp
root@arclib:~# chown -R arclib:arclib /opt/ais
root@arclib:~# su - postgres
postgres@arclib:~$ psql postgres -c "CREATE USER arcstorage; ALTER USER arcstorage WITH PASSWORD 'arcstoragepassword'"
postgres@arclib:~$ createdb arcstorage -O arcstorage -E 'utf-8'
postgres@arclib:~$ exit
root@arclib:~# su - arclib
arclib@arclib:~$ git clone https://github.com/LIBCAS/ARCLib-Archival-Storage.git
arclib@arclib:~$ cd ARCLib-Archival-Storage
arclib@arclib:~$ mvn clean package -DskipTests
arclib@arclib:~$ cp target/archival-storage.jar /opt/ais/archival-storage
arclib@arclib:~$ cp src/main/resources/application.yml /opt/ais/archival-storage/
```

The `/opt/ais/archival-storage/application.yml` should be edited to set up basic properties.
Check for the set of connections to PostgreSQL (_spring.datasource_ and _liquibase_).

The systemd unit for Archival storage:

```systemd
[Unit]
Description=Archival Storage
After=syslog.target

[Service]
Type=simple
User=ais
Group=ais
WorkingDirectory=/opt/ais/archival-storage
ExecStart=/opt/ais/archival-storage/archival-storage.jar
SuccessExitStatus=143

[Install]
WantedBy=multi-user.target
```

Copy this to _/etc/systemd/system/archival-storage.service_, then 

```console
root@arclib:~# systemctl daemon-reload
root@arclib:~# systemctl enable archival-storage.service
root@arclib:~# systemctl start archival-storage.service
```

The users for communication with ARCLib must be created. [BCrypt generator](https://bcrypt-generator.com/) can be used to encode chosen password, lets set it to 'arcstorageuserpassword' (will be written to ARCLib config file later in this guide), the result is then _y2$jdmwlyh2RjtpBXQQErgkae7KEyw21H6x8aThdB2fj7yl6PAP5osoG_. 

```console
root@arclib:~# su - postgres
postgres@arclib:~$ psql arcstorage
```
```sql
INSERT INTO arcstorage_user VALUES ('1', NOW(), NOW(), NULL, 'arclib-read', 'y2$jdmwlyh2RjtpBXQQErgkae7KEyw21H6x8aThdB2fj7yl6PAP5osoG', 'dataspace', 'ROLE_READ', 'root@localhost');
INSERT INTO arcstorage_user VALUES ('2', NOW(), NOW(), NULL, 'arclib-read-write', 'y2$jdmwlyh2RjtpBXQQErgkae7KEyw21H6x8aThdB2fj7yl6PAP5osoG', 'dataspace', 'ROLE_READ_WRITE', 'root@localhost');
INSERT INTO arcstorage_user VALUES ('0', NOW(), NOW(), NULL, 'admin', 'y2$jdmwlyh2RjtpBXQQErgkae7KEyw21H6x8aThdB2fj7yl6PAP5osoG', 'dataspace', 'ROLE_ADMIN', 'root@localhost');
```

Last step is to create at least one datastore, for testing purposes the local file system. Copy the JSON bellow to file _data_space.json_:

```json
{
	"id": "4fddaf00-43a9-485f-b81a-d3a4bcd6dd83",
	"name": "dataspace",
	"host": "localhost",
	"port": 0,
	"priority": 10,
	"storageType": "FS",
	"note": null,
	"config": "{\"rootDirPath\":\"/opt/storage/\"}",
	"reachable": true
}
```

then call (at the arclib server):

```console
arclib@arclib:~$ curl -H "Content-Type: application/json" -H "Authorization: Basic YWRtaW46YXJjc3RvcmFnZXVzZXJwYXNzd29yZA==" -d @data_space.json http://localhost:8081/api/administration/storage
```

The _YWRtaW46YXJjc3RvcmFnZXVzZXJwYXNzd29yZA==_ is Base64 encoded string 'admin:arcstorageuserpassword'.

Finally create the storage dir with correct permissions:

```console
root@arclib:~# mkdir /opt/storage && chown -R arclib:arclib /opt/storage
```

# ARCLib (install and set up)

This part of installation is described in [the official guide](system-setup), the list of commands will be provided only.

## Database preparation

```console
su - postgres
createuser arclib -d -P
createdb arclib -O arclib -E 'utf-8'
exit
```

## Solr set up

Download [conffig sets](https://drive.google.com/file/d/1lK573qxM9GL2alARYpml2cOktmtAohyM/view?usp=sharing), copy the zip file to _/opt_ and unpack it and create them in Solr:

```console
root@arclib:~# cd /opt
root@arclib:~# unzip configsets.zip
root@arclib:~# cp -va arclib-arclibXmlC-schema/ arclib-managed/ /opt/solr/server/solr/configsets/
root@arclib:~# export SOLR_BIN=/opt/solr/bin/solr
root@arclib:~# $SOLR_BIN delete -c arclibDomainC && $SOLR_BIN delete -c formatC && $SOLR_BIN delete -c formatDefinitionC && $SOLR_BIN delete -c ingestIssueC && $SOLR_BIN delete -c arclibXmlC
root@arclib:~# $SOLR_BIN create -c arclibDomainC -d arclib-managed && $SOLR_BIN create -c formatC -d arclib-managed && $SOLR_BIN create -c formatDefinitionC -d arclib-managed && $SOLR_BIN create -c ingestIssueC -d arclib-managed && $SOLR_BIN create -c arclibXmlC -d arclib-arclibXmlC-schema
root@arclib:~# /opt/solr/server/scripts/cloud-scripts/zkcli.sh -cmd upconfig -zkhost localhost:9983 -collection arclibXmlC -confname root@arclib:~# arclibXmlC -confdir /opt/solr/server/solr/configsets/arclib-arclibXmlC-schema/conf
curl 'http://localhost:8983/solr/admin/collections?action=RELOAD&name=arclibXmlC'
```
## Arclib build and install

```console
root@arclib:~# mkdir /opt/arclib
root@arclib:~# mkdir /opt/logs
root@arclib:~# chown arclib:arclib /opt/arclib /opt/logs
root@arclib:~# su - arclib
arclib@arclib:~$ echo "export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64" >> .bashrc
arclib@arclib:~$ source .bashrc
arclib@arclib:~$ git clone https://github.com/LIBCAS/ARCLib.git
mvn clean package -DskipTests
cp ARCLib/system/target/arclib.jar /opt/arclib
cp ARCLib/system/src/main/resources/application.yml /opt/arclib/
su - postgres
createuser arclib -d -P
createdb arclib -O arclib -E 'utf-8'
exit
```

Now edit the /opt/arclib/application.yml and set up necessary fields. Important parts are:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/arclib
    driver-class-name: org.postgresql.Driver
    name: mainPool
    username: arclib
    password: <thepasswordusedforthearclibuser> 
```

```yaml
liquibase:
    changeLog: classpath:/dbchangelog.arclib.xml
    url: jdbc:postgresql://localhost:5432/arclib
    user: arclib
    password: <thepasswordusedforthearclibuser>
```

```yaml
arclib:
  version: 1.0
  path:
    workspace: /opt/arclib/workspace
    quarantine: /opt/arclib/workspace/quarantine
    fileStorage: /opt/arclib/fileStorage
```

```yaml
ldap:
    enabled: true
    server: ldap://localhost:389
    startTls: false
    bind.dn: cn=admin,...    
    bind.pwd: ldappassword
```

Connection to Archival storage - generate strings for basic auth:

```console
echo -n "arclib-read:arcstorageuserpassword" | base64
echo -n "arclib-read-write:arcstorageuserpassword" | base64
echo -n "admin:arcstorageuserpassword" | base64
```
and copy them to

```yaml
archivalStorage:
  api: http://localhost:8081/api      
  debugLocation: arcStorageData
  authorization.basic:
    read: YXJjbGliLXJlYWQ6YXJjc3RvcmFnZXVzZXJwYXNzd29yZA==
    readWrite: YXJjbGliLXJlYWQtd3JpdGU6YXJjc3RvcmFnZXVzZXJwYXNzd29yZA==
    admin: YWRtaW46YXJjc3RvcmFnZXVzZXJwYXNzd29yZA==
```

Set up Systemd unit

```systemd
[Unit]
Description=ARCLib
Wants=network-online.target
After=network-online.target

[Service]
WorkingDirectory=/opt/arclib

User=arclib
Group=arclib

ExecStart=/usr/bin/java -jar -Xms2g -Xmx6512m /opt/arclib/arclib.jar

StandardOutput=journal
StandardError=inherit

# Disable timeout logic and wait until process is stopped
TimeoutStopSec=0

# SIGTERM signal is used to stop the Java process
KillSignal=SIGTERM

# Send the signal only to the JVM rather than its control group
KillMode=mixed

# Java process is never killed
SendSIGKILL=no

# When a JVM receives a SIGTERM signal it exits with code 143
SuccessExitStatus=143

[Install]
WantedBy=multi-user.target
```