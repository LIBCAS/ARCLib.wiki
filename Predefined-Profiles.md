There are several ingest profiles created during ARCLib development tuned to particular SIP formats produced by various Czech libraries. This page describes these predefined profiles and provides SQL insert scripts to get started.

All predefined profiles are set to run in debug mode so no data are sent to Archival Storage.  
All predefined profiles uses a default producer. Transfer area of the default producer is set to `default` -> folder named `default` must be created inside the folder defined at [arclib.path.fileStorage property in application.yml](system-setup#paths-to-folders). 
```sql
INSERT INTO public.arclib_producer(id, created, updated, name, transfer_area_path) VALUES ('2873084d-a73e-40e8-85ed-7d77e13b36bb', current_timestamp, current_timestamp, 'DefaultProducer', 'default');
```
# NDK
* [defaultCompleteWorkflowDefinition.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/defaultCompleteWorkflowDefinition.sql)
* [ndkProfiles.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/ndkProfiles.sql)
# ProArc
* [defaultCompleteWorkflowDefinition.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/defaultCompleteWorkflowDefinition.sql)
* [proarcProfiles.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/proarcProfiles.sql)
# Kramerius
* [workflowDefinitionWithoutFixityChecker.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/workflowDefinitionWithouFixityChecker.sql)
* [krameriusProfiles.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/krameriusProfiles.sql)
# DSPACE
## SAF
* [workflowDefinitionWithoutFixityChecker.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/workflowDefinitionWithouFixityChecker.sql)
* [dspaceSafProfiles.sql](https://github.com/LIBCAS/ARCLib/wiki/sql/dspaceSafProfiles.sql)
