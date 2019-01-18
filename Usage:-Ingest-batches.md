- **Acessible to**: all users
- **Usecase**: management of batches and solving of incidents that occured during the ingest process

The dashboard shows a list of baches and allows sorting using the attributes `Producer`, `Created`, `Updated`, `State`.
Next to the batches with the state `Suspended` the table contains buttons allowing to **Resume** or **Cancel** the batch.
Similarly, in the batches with the state `Processing` the dashboard allows the user to **Suspend** or **Cancel** the batch using the respective buttons.

| Action | Description |
| ------ | ----------- |
| **Suspend** | suspends execution of batch, already started ingestion workﬂows continue until the end, no new ingest workﬂows will be started |
| **Resume** | resumes previously suspended batch, ingest workﬂows for unprocessed SIP packages are started automatically |
| **Cancel** | cancels execution of batch, all ingest workflows with the state `PROCESSING` are terminated |

An instance of Batch can transition between the states:
- **Processing** – execution of batch has started and some of the SIP
packages belonging the batch are in the state `Processing`

- **Suspended** – batch has been suspended on request of the user,
the batch can be resumed again

- **Processed** – ingest workﬂows of all SIP packages of the batch
have either successfully or unsuccessfully finished

- **Canceled** – execution of batch has been canceled on request of
the user or because of multiple failures of SIP ingest workﬂows, batch is canceled automatically in the moment when more 
than half of SIPs belonging the batch have finished with failure and there is a SIP package to be processed, the batch cannot be resumed again

![](https://github.com/LIBCAS/ARCLib/blob/master/wiki/img/Batch_state_diagram.svg)

## Batch detail
For the detail of a specific batch click the batch in the dashboard. This page contains additional information about the batch:
- *Workflow configuration*
- *transfer area path*
- list of associated *ingest workflows*
- list of related *incidents*

| Action | Description |
| ------ | ----------- |
| **Solve incident** | user selects checkboxes for incidents that he wants to resolve with a new workflow configuration, from the drop down list chooses the operation **Solve** and in the text area **Workflow configuration** provides the new configuration |
| **Cancel incident** | user selects checkboxes for incident that he wants to cancel, from the drop down list chooses the operation **Cancel** and in the text area **Reason** provides a reason for the cancelation |

## Ingest workflow detail
For the detail of an ingest workflow click the ingest workflow in the table with the list of ingest workflows. This detail contains comprehensive information about the ingest workflow process and most importantly, it allows debugging of failed ingest workflows.
- The attribute **Message** states the reason of failure and **Stack trace** contains the body of the exception that occured during the ingest workflow process. This relates to the exceptions that were unable to be resolved as incidents by a change of workflow config and caused a ingest workflow process failure.
- The table `Incidents` shows the list of incidents that occured during the execution and are waiting to be resolved.

## Incident detail
For the detail of an incident click the incident in the table with the list of incidents. In the detail you can see:
- **Timestamp** - time when the incident occured
- **Message** - message with the failure description 
- **Stack trace** - full exception stack trace
- **Workflow configuration** - workflow configuration used when the incident occured