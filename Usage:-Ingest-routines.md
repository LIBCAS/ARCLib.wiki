* **Accessible to**: all users
* **Usage**: admininistration of Ingest routines

Ingest routines are the second way to ingest SIPs next to the direct ingestion of SIP.

| Attribute | Description|
| -------- | -------- |
| **Name** | name of the ingest routine|
| **Producer profile** | producer profile to be used in the ingest process |
| **CRON expression** | CRON expression specifying when the batch ingestion should be triggered, expression must consist of six fields: http://www.quartz-scheduler.org/documentation/quartz-2.x/tutorials/crontrigger.html |
| **Active** | boolean value, if it is set to true, the ingest routine is activated, otherwise deactivated |
| **Workflow configuration** | JSON configuration of the ingest workflow |
| **Tranfsfer area path** | file path to a folder which the ingest routine will be scanning for an occurrence of new data to be ingested, this path is relative to the path of the [transfer area](https://github.com/LIBCAS/ARCLib/wiki/Administration#transfer-area) of the producer |

*NOTE: Arclib computes the resulting ingest workflow config by merging the producer ingest workflow config and the config provided with the ingest routine.*

All the following operation are available only to user with ROLE_ARCHIVIST and ROLE_SUPER_ADMIN.

| Action | Description|
| -------- | -------- |
| **Create** | From the dashboard, user creates a new ingest routine.|
| **Edit** | From the dashboard, user clicks on one ingest routine from list. On the ingest routine detail page the ingest routine can be edited. User clicks on the *Save and close* button to save the changes. |
| **Delete** | From the dashboard, user clicks on the bin button next to the given ingest routine.