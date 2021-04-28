This page provides instructions to install and set up ARCLib on Debian-like systems (including Ubuntu). This is not officially supported guide and should be considered as an complementary to the [official System Setup](system-setup). The information bellow can be outdated and is provided without warranty. However, it could be helpful for Debian-like system administrators. 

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

## Solr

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

