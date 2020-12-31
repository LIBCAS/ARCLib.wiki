There are several ingest profiles created during ARCLib development tuned to particular SIP formats produced by various Czech libraries. This page describes these predefined profiles and provides SQL insert scripts to get started.

All predefined profiles are set to run in debug mode so no data are sent to Archival Storage.  
All predefined profiles uses a default producer. Transfer area of the default producer is set to `default` -> folder named `default` must be created inside the folder defined at [arclib.path.fileStorage property in application.yml](system-setup#paths-to-folders). 
```sql
INSERT INTO public.arclib_producer(id, created, updated, name, transfer_area_path) VALUES ('aa7ddcc5-5b81-4747-bfeb-1850d952a359', current_timestamp, current_timestamp, 'DefaultProducer', 'default');
```
Most of the profiles uses the same Workflow Definition.

# NDK

# ProArc

# Kramerius
