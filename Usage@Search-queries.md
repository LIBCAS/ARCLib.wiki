* **Accessible to:** all users
* **Usage:** list saved AIP queries of the logged on user

| Action | Description|
| -------- | -------- |
| **Show search results** | Shows search results found in the moment the search query was saved |
| **Export search results** | Exports search results as a collection of DIP packages. User selects *time and date* of the export and the *export type*. |
| **New search based on query** | Performs new search based on the query |
| **Delete query** | Deletes search query |
| **Delete export routine** | Deletes export routine associated to the search query. User clicks on the *delete export routine* button next to the search query. Visible only for search queries with an existing export routine. |

 There are three types of export:
- **Export just XML** - in this case only the XMLs are exported for every AIP
- **Export whole content of AIP including all XML versions** - SIP content together with all versions of XML are exported for every AIP
- **Export whole content of AIP including latest XML version** - SIP content together with the latest version of XML are exported for every AIP

For those search queries, for which an DIP export has been triggered, the table shows the respective values in columns **export location path** and **export time**.

**Note that data of ingests ingested in debug mode are not exported.**