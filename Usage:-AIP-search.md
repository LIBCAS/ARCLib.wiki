* **Accessible to**: all user roles
* **Usecase**: searching in indexed fields of AIP packages

## Search formular
The page allows users:
* **Sorting** - In the top left corner user selects from drop down menu attribute for sorting of the results. Results can be sorted ascendingly or descendingly.

* **Filtering** - User fills the attributes with values to filter by. There are several operations to use in filter: **equality**, **nonequality**, **prefix**, **sufix** and **occurence in string**.

The indexed fields are grouped by the sections of ARCLibXml. There are three indexed fields that are not incluced in the ARCLibXml:
* **Producer ID**: id of the producer that owns the ingested AIP
* **User ID**: id of the user that ingested the AIP
* **AIP state**: state of the AIP at archival storage

Every ARCLibXml has saved in index the associated state of AIP package:
- `null` - AIP is saved only locally in ARClib, but has not yet been persisted in Archival storage
- `PRE_PROCESSING` - phase before processing, during which, for example, the checksum of the object is verified after the transfer
-  `PROCESSING` - object is being processed (creating/deleting/rollback), used for both SIP and XML, stored also at storage layer
- `ARCHIVED` - object creation has finished and now is archived, used for both SIP and XML, stored also at storage layer
- `ROLLED_BACK` - object processing has failed and so its file content was physically deleted from the storage, used for both SIP and XML, record itself remains in database and also in storage
- `DELETED` - object has been physically deleted from the storage, used only for SIP (XMLs cant be deleted), stored also at storage layer
- `REMOVED` - object has been logically removed: it exists in storage but should not be accessible to all users, used only for SIP (XMLs cant be removed), stored also at storage layer
- `ARCHIVAL_FAILURE` - object archiving has failed and following rollback has also failed
- `DELETION_FAILURE` - object deletion has failed

The field **document** enables full text searching in ARCLibXml documents.

For reseting the formular and the list of results click the button **Reset** at the bottom of the page.

## Actions
| Action | Description|
| -------- | -------- |
| **Save search query** | User fills the query name and clicks on Save button and saves search query that can be later retrieved on page `Search queries` |
|**Perform search** | User clisks on *Send* button and performs new search based on the query |

After hitting the *Send* button a list of AIPs found is shown at the botton of the page. The results are organized in a table consitings of four columns:
* **Authorial ID** - authorial id of the authorial package
* **AIP ID** - id of the AIP package (same as SIP id)
* **Xml version** - consists of two parts, before the dot - `number of SIP version`, after the dot - `number of XML version`
* **State** - state of the AIP package, one of: `PROCESSED`, `PERSISTED`, `REMOVED`, DELETED`

Only the users with ROLE_ADMIN and ROLE_SUPER_ADMIN can see packages with states `REMOVED` and `DELETED`.

Each line represents a single ARCLib Xml. After clicking on one of the search results, user is shown with an AIP detail. This page lists all the identifiers related to the given ARCLib Xml and a file structure of the AIP package.

| Action | Description|
| -------- | -------- |
| **Download AIP** | Users clicks on the *Download aip* button in the list of AIP packages or at the *Download aip* button in the AIP detail. Available only for packages with state PERSISTED. |
| **Download XML** | Users clicks on the *Download xml* button in the list of AIP packages or at the *Download xml* button in the AIP detail. Available only for packages with state PERSISTED. |
| **Edit** |  User clicks on the *Edit* button in the AIP detail to start editation of XML. The action is available only for that ARCLib Xml of AIP that has the latest xml version and latest physical verison. Accessible only for users with ROLE_EDITOR and ROLE_SUPER_ADMIN. See page *Editation of arclib xml* for further information. |
| **Remove AIP** | User clicks on the *Remove* aip button in the AIP detail. Removing performs a logical deletion of a package. A logicaly deleted package can be renewed again. Available only for packages with state PERSITED. Accessible for users with ROLE_ARCHIVIST, ROLE_ADMIN and ROLE_SUPER_ADMIN. |
| **Renew AIP** |  User clisks on the *Renew aip* button in the AIP detail. Available only for package with state REMOVED. Accessible for users with ROLE_ARCHIVIST, ROLE_ADMIN and ROLE_SUPER_ADMIN. |
| **Delete AIP** | User clicks on the *Delete aip* button in the AIP detail. Deletion creates a deletion request that has to be confirmed by two other users. Available only for packages with state PERSITED or REMOVED. Accessible for users with ROLE_ARCHIVIST, ROLE_ADMIN and ROLE_SUPER_ADMIN. |
| **Test on Storage** | User clicks on the *Test on storage* select box in the AIP detail and chose the logical storage. The object is looked up at the selected storage and its checksum is verified. Result of the verification is displayed to the user in a popup window. |