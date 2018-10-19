* **Accessible to:** ROLE.SUPER_ADMIN
* **Usecase:** administration of logical storages of the Archival Storage

| Action | Description|
| -------- | -------- |
| **Storage dashboard** | Shows attached logical storages. The *write only* and *reachable* fields are set automatically by the Archival Storage application. |
| **Storage attachment** | From the dashboard user clicks the button and fills the form (see wiki of the Archival Storage for example storage configurations). Before the storage is attached it is tested for reachability. If the storage is not reachable or other error occurs the error message is shown at the bottom of the modal. Otherwise the storage is attached and its synchronization starts. |
| **Storage detail** | From the dashboard user clicks on one storage from list. Detail page contains information about storage and its synchronization status. If the synchronization status differs from *Done* the synchronization is in progress and the storage is not ready for read requests. If the synchronization is running or has successfully finished the green circle is displayed at the top left corner, otherwise, if the synchronization encountered an error, there is a button to continue with the synchronization.|
| **Continue with sync** | From the storage detail user clicks on the button with red circle in the top left corner. Typically, the synchronization error may need an manual fix by an administrator so the button should be clicked after the fix is done. |
| **Edit storage** | From the storage detail, user clicks on the edit button in the top right corner. Only some attributes of the storage are editable. |
| **Delete storage** | From the storage detail user clicks on the bin button in the top right corner. Storage may be deleted only if there are more storages than the configured minimum of the Archival Storage instance. |