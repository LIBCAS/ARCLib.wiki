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
| **Tranfsfer area path** | file path to a folder which the ingest routine will be scanning for an occurrence of new data to be ingested, this path is relative to the path of the transfer area of the producer |

*NOTE: Arclib computes the resulting ingest workflow config by merging the producer ingest workflow config and the config provided with the ingest routine.*

All the following operation are available only to user with ROLE_ARCHIVIST and ROLE_SUPER_ADMIN.

| Action | Description|
| -------- | -------- |
| **Create** | From the dashboard, user creates a new ingest routine.|
| **Edit** | From the dashboard, user clicks on one ingest routine from list. On the ingest routine detail page the ingest routine can be edited. User clicks on the *Save and close* button to save the changes. |
| **Delete** | From the dashboard, user clicks on the bin button next to the given ingest routine.

## Ingest routines and Transfer area
* Transfer area can be mapped to external storage as NFS or SFTP.
* Every producer has its own folder in transfer area (attribute of the producer entity).
* Every ingest routine can be mapped to a custom folder nested anywhere inside the folder of the related producer by setting its transfer area attribute. If the attribute is not set, routine is mapped to the root folder of the producer.
* Producer adds SIP packages to the folder mapped with the routine.
* When the routine job is triggered by the CRON period, ARCLib worker nodes starts copying SIPs into the ARCLib workspace as part of the ingest workflow. Only SIPs located directly in the mapped folder are processed.

## Requirements for the SIP packages saved in transfer area
* SIP packages must respect the format: **packageName.zip** + **packageName.sums**, the file extensions **.zip** a **.sums** are compulsory
* the name of the root folder contained in the zipped file must have the same name as the zipped file (without the `.zip` file extension)
* encoding of **packageName.sums** must be in UTF-8
* file content of **packageName.sums** must respect the format:
**{FIXITY TYPE}** **{FIXITY VALUE}**, fixity type is one of: `MD5, Crc32, Sha512`, e.g. *MD5 8501E49E4A2A5FA4BD1843E674C1B1D5*