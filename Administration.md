This page describes the organization of data in ARCLib so that the administrator can explore and debug the data. Moreover, it describes the debugging process of a running instance of ARCLib and logging.

# Organization of data
## Transfer area
- transfer area is by default mapped to the `fileStorage` folder located at the root of the project, the folder path is configurable in `application.yml` (it can be mapped to an external storage as `NFS` or `SFTP`)
- every producer has its own folder in transfer area
- producer adds SIP packages to be ingested into his folder or to subfolders of this folder
- SIP packages are stored in the format: **packageName.zip** + **packageName.sums**, the file extensions **.zip** a **.sums** are compulsory
- encoding of **packageName.sums** is UTF-8
- file content of **packageName.sums** respects the format:
    **{FIXITY TYPE}** **{FIXITY VALUE}**, fixity type is one of: `MD5, Crc32, Sha512`, e.g. _MD5 8501E49E4A2A5FA4BD1843E674C1B1D5_
- if the parameter `deleteSipFromTransferArea` in `application.yml` is set to true, SIP packages are deleted after the successfull finish of ingest workflow process

## Workspace

- workspace is by default mapped to `workspace` folder located at the root of the project (created automatically if it does not exits), path to the folder is configurable in `application.yml`
- every ingest workflow has its own folder in Workspace with the name same as the XML id, e.g. `ARCLIB_000000004`
- this folder contains the `.zip` file with the SIP content and the unpacked SIP content
- after the ingest workflow has finished, the folder belonging ingest workflow is deleted

## Quarantine
- quarantine folder is by default mapped to `quarantine` folder located in the Workspace folder (created automatically if it does not exits), the folder path is configurable in `application.yml`
- in the moment when SIP is moved to quarantine, a folder is created in the quarantine folder with the name same as the XML ID (e.g. `ARCLIB_000000004`) and both the `.zip` file with SIP content as well as the unzipped SIP content is moved to this folder

## Debug archival storage
- place to which the SIP packages are stored instead of the real Archival storage when the debugging mode is activated
- represented by a folder named `arcStorageData` located in Workspace

## Lists of indexed attributes of ARClibXml
The indexation of ARCLibXml is defined in the file `resources/index/arclibXmlDefinition.csv`

Its content is identical with the document: https://docs.google.com/spreadsheets/d/1OR_NyrTfajZo5emu4PV2c0-pA3D6s2E6lcyx2cJXzLU/edit

# Debugging
Debugging the Arclib running as a system service with name `arclib`:
1.  `sudo systemctl status arclib`

2.  `journalctl -u arclib --since "2018-01-24 23:25:50" --no-pager`, replace 2018-01-24 23:25:50 with a date in the format `YYYY-MM-DD HH:MM:SS`

Accessing the debugging version of Archival storage running at `/arclib/debug`:
1.  **exportAip**: `/aip/export/{aipId}` - exports AIP
2.  **exportXml**:`/aip/export/{aipId}/xml` - exports the latest or the specified version of ARCLibXml
3.  **forget**: `/{batchId}/forget` - deletes batch and all its respective ingest workflows, applicable only for batches processed using a producer profile in the **debugging mode**, accessible for user with `Roles.ADMIN, Roles.SUPER_ADMIN and Roles.ARCHIVIST`

# Logging
Each day there are four files created containing the specific groups of logs: 
1. **arclib.{DATE}.log** - info log file

2. **arclib.debug.{DATE}.log** - debug log file

3. **arclib.error.{DATE}.log** - error log file

4. **arclib.audit.{DATE}.log** - audit log file

There are five levels of logs + audit logs:

| **Log level** | **Console** | **Debug log file** | **Info log file** | **Error log file** | **Audit log file** | **Description** |
| -------- | -------- | --------- | --------- | --------- | --------- | ----------- |
| **ERROR** | X | X | X | X | - | fatal errors |
| **WARN** | X | X | X | - | - | unexpected states that are not fatal errors | 
| **INFO** | X | X | X | - | - | high level information | 
| **DEBUG** | X | X | - | - | - | medium level information | 
| **TRACE** | X | - | - | - | - | low level information | 
| **AUDIT** | X | - | - | - | X | audit information |

# Process of generation of sample data
To generate new ArclibXml sample data and store them to the appropriate folder (`src/main/resources/sampleData`), perform the following steps (on localhost and production server respectively).

ON LOCALHOST:
1. **generate sample ArclibXml** - run ingest on a test package and save the resulting ArclibXml to a desired path
2. **generate all versions of ArclibXml** - call endpoint `/api/administration/generateSampleArclibXmls`, with the path to the sample ArclibXml from the step one:
	- system rewrites sample data in folder `sampleData` (ArclibXMLs and their hashes)
	- system rewrites sample data (init.sql) for database

3. **update sample data at archival storage** - call endpoint `/api/administration/update_sample_archival_storage_data`, with the path to `arclib/src/main/resources/sampleData` and absolute path to `archival-storage/data/arclib`:
        - system rewrites the sample data at archival storage (replacing files and folders having the same file names) while keeping other data untouched
         - (Optional, **WARRNING: cleans all data at archival storage**) to perform a full clean up of data at archival storage call the endpoint `/api/administration/clean_up_archival_storage_data` before calling the `/api/administration/update_sample_archival_storage_data` endpoint

ON REMOTE:
1. **deploy Arclib**
2. copy folder `arclib/src/main/resources/sampleData` from localhost to `/tmp` folder on server (accessible to all users)
3. **update sample data at archival storage** - call endpoint `/api/administration/update_sample_archival_storage_data`, with the path to `sampleData` and path to `archival-storage/data/arclib`
      - system rewrites the sample data at archival storage (replacing files and folders having the same file names) while keeping other data untouched
     - (Optional, **WARRNING: cleans all data at archival storage**) to perform a full clean up of data at archival storage call the endpoint `/api/administration/clean_up_archival_storage_data` before calling the `/api/administration/update_sample_archival_storage_data` endpoint