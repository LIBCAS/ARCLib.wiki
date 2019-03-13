* **Accessible to:** all users
* **Usecase:** administration of validation profiles

Validation profile is a structured XML file that specifes the process of SIP validation performed during ingest process.

| Action | Description|
| -------- | -------- |
| **Create** | From the dashboard, user creates a new validation profile by specifying a name and an XML definition of the validation profile.  Accessible to ROLE.ADMIN and ROLE.SUPER_ADMIN. |
| **Edit** | From the dashboard, user clicks on one validation profile from list. On the validation profile detail page the validation profile can be edited. User clicks on the *Save and close* button to save the changes. Accessible to ROLE.ADMIN and ROLE.SUPER_ADMIN. |
| **Delete** | From the dashboard, user clicks on the bin button next to a validation profile. Accessible to ROLE.SUPER_ADMIN. |

Validation profile consist of a list of validation rules. Validation rule is an elementary test of a property related to the SIP package that is used during the process of SIP validation. There are three types of validation rules:

1.  **validationSchemaCheck** - check of a file against Validation scheme, consists of two parts:
    *  **filePathGlobPattern** - pattern expression describing path to a file in scope of a SIP package
    *  **schema** - XML schema used for the validation encoded in the Base64 format

If there is no file matching the glob pattern found, then no check is performed, check succeeds automatically.

2.  **nodeCheck** - check of value of an element/attribute, consists
of three parts:
    *  **filePathGlobPattern** - pattern expression describing path to a file in scope of a SIP package
    *  **xPath** - XPath to a node in within the file
    *  **value / regex** - value or regex expression against which

If there is no file matching the glob pattern found, then no check is performed, check succeeds automatically.

the node value is compared
3.  **fileExistenceCheck** - check of existence of a file, has only one part:
    *  **filePathGlobPattern** - glob pattern expression describing path to a file in scope of a SIP package

The precise definition of the format can be seen at `src/main/resources/xmlSchemas/validationProfile.xsd` and a sample validation profile at `src/test/resources/validation/validationProfileMixedChecks.xml`.