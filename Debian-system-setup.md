This page provides instructions to install and set up ARCLib on Debian-like systems (including Ubuntu). This is not officially supported guide and should be considered as an complementary to the [official System Setup](system-setup). The information bellow can be outdated and is provided without warranty. However, it could be helpful for Debian-like system administrators. 

Tested on: Debian 10

# Dependencies

## Git

Git will be used in the instructions bellow.

`aptitude install git`

## Java

Java 11 is required. Maven is required. Java 11 is default in Debian 10. 

`aptitude install default-jdk`
`aptitude install maven`

## Database

PostgreSQL is required, default works properly.

`aptitude install postgresql`
`systemctl start postgresql`
`systemctl enable postgresql`

## LDAP

Users (including administrator) must be stored in LDAP. If you don't have LDAP server, you need to install and set up local one:

`apt install slapd ldap-utils`

Debian would ask to set up admin user (including _ldappassword_ which will be needed later), who can be used also for testing purposes in ARCLib. You can check the database using `slapcat`.
Creating users etc. are beyond the scope of this guide.
 



