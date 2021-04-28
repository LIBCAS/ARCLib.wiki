This page provides instructions to install and set up ARCLib on Debian-like systems (including Ubuntu). This is not officially supported guide and should be considered as an complementary to the [official System Setup](system-setup). The information bellow can be outdated and is provided without warranty. However, it could be helpful for Debian-like system administrators. 

These instructions are summarized "one command per line" at the end of this document.

Tested on: Debian 10



# Dependencies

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

DROID is not a part of official Debina repo, will be installed manually:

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



