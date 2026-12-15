# Data

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `cancel-ingestion` | --aws-account-id --data-set-id --ingestion-id | Arn, IngestionId |  |
| `create-data-set` | --aws-account-id --data-set-id --name --physical-table-map --import-mode | Arn, DataSetId, IngestionArn, IngestionId |  |
| `create-data-source` | --aws-account-id --data-source-id --name --type | Arn, DataSourceId, CreationStatus |  |
| `create-ingestion` | --data-set-id --ingestion-id --aws-account-id | Arn, IngestionId, IngestionStatus |  |
| `create-refresh-schedule` | --data-set-id --aws-account-id --schedule | ScheduleId, Arn |  |
| `create-vpc-connection` | --aws-account-id --vpc-connection-id --name --subnet-ids --security-group-ids --role-arn | Arn, VPCConnectionId, CreationStatus, AvailabilityStatus |  |
| `delete-data-set` | --aws-account-id --data-set-id | Arn, DataSetId |  |
| `delete-data-set-refresh-properties` | --aws-account-id --data-set-id |  |  |
| `delete-data-source` | --aws-account-id --data-source-id | Arn, DataSourceId |  |
| `delete-refresh-schedule` | --data-set-id --aws-account-id --schedule-id | ScheduleId, Arn |  |
| `delete-vpc-connection` | --aws-account-id --vpc-connection-id | Arn, VPCConnectionId, DeletionStatus, AvailabilityStatus |  |
| `describe-data-set` | --aws-account-id --data-set-id | DataSet |  |
| `describe-data-set-permissions` | --aws-account-id --data-set-id | DataSetArn, DataSetId, Permissions |  |
| `describe-data-set-refresh-properties` | --aws-account-id --data-set-id | DataSetRefreshProperties |  |
| `describe-data-source` | --aws-account-id --data-source-id | DataSource |  |
| `describe-data-source-permissions` | --aws-account-id --data-source-id | DataSourceArn, DataSourceId, Permissions |  |
| `describe-ingestion` | --aws-account-id --data-set-id --ingestion-id | Ingestion |  |
| `describe-refresh-schedule` | --aws-account-id --data-set-id --schedule-id | RefreshSchedule, Arn |  |
| `describe-vpc-connection` | --aws-account-id --vpc-connection-id | VPCConnection |  |
| `list-data-sets` | --aws-account-id | DataSetSummaries | auto |
| `list-data-sources` | --aws-account-id | DataSources | auto |
| `list-ingestions` | --data-set-id --aws-account-id | Ingestions | auto |
| `list-refresh-schedules` | --aws-account-id --data-set-id | RefreshSchedules |  |
| `list-vpc-connections` | --aws-account-id | VPCConnectionSummaries | token |
| `put-data-set-refresh-properties` | --aws-account-id --data-set-id --data-set-refresh-properties |  |  |
| `search-data-sets` | --aws-account-id --filters | DataSetSummaries | auto |
| `search-data-sources` | --aws-account-id --filters | DataSourceSummaries | auto |
| `update-data-set` | --aws-account-id --data-set-id --name --physical-table-map --import-mode | Arn, DataSetId, IngestionArn, IngestionId |  |
| `update-data-set-permissions` | --aws-account-id --data-set-id | DataSetArn, DataSetId |  |
| `update-data-source` | --aws-account-id --data-source-id --name | Arn, DataSourceId, UpdateStatus |  |
| `update-data-source-permissions` | --aws-account-id --data-source-id | DataSourceArn, DataSourceId |  |
| `update-refresh-schedule` | --data-set-id --aws-account-id --schedule | ScheduleId, Arn |  |
| `update-spice-capacity-configuration` | --aws-account-id --purchase-mode |  |  |
| `update-vpc-connection` | --aws-account-id --vpc-connection-id --name --subnet-ids --security-group-ids --role-arn | Arn, VPCConnectionId, UpdateStatus, AvailabilityStatus |  |
