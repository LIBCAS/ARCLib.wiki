Changes of ARCLib XML structure or its Solr schema may require that upgrade is followed with either reindex or even reingest of data stored in Archival Storage.

### Reindex

*Changes of the Solr schema of the ARCLib XML are likely to require reindex.*

* Reindex means retrieving ARCLib XML from Archival Storage and writing it to Solr (rewriting current Solr record).
* There is currently no support for per-producer or per-XML reindex, the reindex must be done for whole repository. See [Usage@Index](usage@index) on how to reindex.

### Reingest

*Reingest may be needed if the structure of ARCLib XML changes.*  

* Reingest means running the whole ingest process of SIP which was already ingested in the past. ARCLib detects reingest and creates new AIP XML version to already present AIP (instead of treating the SIP as new package and duplicating it data). 

There are two cases when ARCLib XML structure may change:

**A) Update of source code related to ARCLib XML creation**  
See release notes for consequences.

**B) Change of the SIP profile or Workflow definition of particular Producer**  
Reingest your data if you require at least your newest ARCLib XMLs to have the latest format or you rely on searching in new/modified elements/attributes. Also take into consideration that in ARCLib there are:
* Nodes which are mapped to fields explicitly defined in Solr schema (fine search)
* Nodes which are indexed only as a part of the fulltext index covering the whole ARCLib XML document

See [Reingest](usage@reingest) section for information on how to reingest.