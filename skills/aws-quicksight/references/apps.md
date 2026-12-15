# Apps

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `batch-delete-knowledge-base` | --aws-account-id --knowledge-base-ids | Deleted, Errors |  |
| `create-action-connector` | --aws-account-id --action-connector-id --name --type --authentication-config | Arn, CreationStatus, ActionConnectorId |  |
| `create-agent` | --aws-account-id --agent-id --name | Arn, AgentId, AgentStatus, AgentName |  |
| `create-flow` | --aws-account-id --name --flow-definition | Arn, FlowId |  |
| `create-inbound-connector` | --aws-account-id --inbound-connector-id --name --inbound-connector-configuration | InboundConnectorId, Arn, TenantUrl, InboundConnectorStatus, CreatedTime |  |
| `create-knowledge-base` | --aws-account-id --knowledge-base-id --name --data-source-arn --knowledge-base-configuration | KnowledgeBaseArn, KnowledgeBaseId, CreationStatus |  |
| `create-knowledge-base-refresh-schedule` | --aws-account-id --knowledge-base-id --schedule-id --schedule-frequency | ScheduleId, KnowledgeBaseArn |  |
| `delete-action-connector` | --aws-account-id --action-connector-id | Arn, ActionConnectorId |  |
| `delete-agent` | --agent-id --aws-account-id |  |  |
| `delete-app` | --aws-account-id --app-id |  |  |
| `delete-flow` | --aws-account-id --flow-id |  |  |
| `delete-inbound-connector` | --aws-account-id --inbound-connector-id | InboundConnectorId |  |
| `delete-knowledge-base` | --aws-account-id --knowledge-base-id | KnowledgeBaseArn, KnowledgeBaseId |  |
| `delete-knowledge-base-refresh-schedule` | --aws-account-id --knowledge-base-id --schedule-id | ScheduleId, KnowledgeBaseArn |  |
| `describe-action-connector` | --aws-account-id --action-connector-id | ActionConnector |  |
| `describe-action-connector-permissions` | --aws-account-id --action-connector-id | Arn, ActionConnectorId, Permissions |  |
| `describe-agent` | --agent-id --aws-account-id | Agent |  |
| `describe-agent-permissions` | --agent-id --aws-account-id | Arn, AgentId, Permissions |  |
| `describe-app` | --aws-account-id --app-id | App |  |
| `describe-app-permissions` | --aws-account-id --app-id | AppId, Arn, Permissions |  |
| `describe-automation-job` | --aws-account-id --automation-group-id --automation-id --job-id | Arn, CreatedAt, StartedAt, EndedAt, JobStatus, InputPayload, OutputPayload |  |
| `describe-flow` | --aws-account-id --flow-id --publish-state | Flow |  |
| `describe-inbound-connector` | --aws-account-id --inbound-connector-id | InboundConnector |  |
| `describe-knowledge-base` | --aws-account-id --knowledge-base-id | KnowledgeBase |  |
| `describe-knowledge-base-permissions` | --aws-account-id --knowledge-base-id | KnowledgeBaseArn, KnowledgeBaseId, Permissions |  |
| `describe-knowledge-base-refresh-schedule` | --aws-account-id --knowledge-base-id --schedule-id | Schedule, KnowledgeBaseArn |  |
| `get-flow-metadata` | --aws-account-id --flow-id | Arn, FlowId, Name, Description, PublishState, UserCount, RunCount, CreatedTime, LastUpdatedTime |  |
| `get-flow-permissions` | --aws-account-id --flow-id | Arn, FlowId, Permissions |  |
| `list-action-connectors` | --aws-account-id | ActionConnectorSummaries | auto |
| `list-agents` | --aws-account-id | AgentSummaries | token |
| `list-apps` | --aws-account-id | AppSummaryList | auto |
| `list-flows` | --aws-account-id | FlowSummaryList | auto |
| `list-inbound-connector-application-associations` | --aws-account-id --inbound-connector-id | ApplicationAssociations | auto |
| `list-inbound-connectors` | --aws-account-id | InboundConnectorSummaries | auto |
| `list-knowledge-base-refresh-schedules` | --aws-account-id --knowledge-base-id | ScheduleSummaries, KnowledgeBaseArn | auto |
| `list-knowledge-bases` | --aws-account-id | KnowledgeBaseSummaries | auto |
| `search-action-connectors` | --aws-account-id --filters | ActionConnectorSummaries | auto |
| `search-agents` | --aws-account-id --filters | AgentSummaries | token |
| `search-apps` | --aws-account-id --filters | AppSummaryList | auto |
| `search-flows` | --aws-account-id --filters | FlowSummaryList | auto |
| `search-knowledge-bases` | --aws-account-id | KnowledgeBaseSummaries | auto |
| `start-automation-job` | --aws-account-id --automation-group-id --automation-id | Arn, JobId |  |
| `update-action-connector` | --aws-account-id --action-connector-id --name --authentication-config | Arn, ActionConnectorId, UpdateStatus |  |
| `update-action-connector-permissions` | --aws-account-id --action-connector-id | Arn, ActionConnectorId, Permissions |  |
| `update-agent` | --agent-id --aws-account-id --name | Arn, AgentId, AgentStatus, FailedToAddSpaces, FailedToRemoveSpaces, FailedToAddActionConnectors, FailedToRemoveActionConnectors |  |
| `update-agent-permissions` | --agent-id --aws-account-id | Arn, AgentId, Permissions |  |
| `update-app-permissions` | --aws-account-id --app-id | Arn, AppId, Permissions, Visibility |  |
| `update-flow` | --aws-account-id --flow-id | Arn, FlowId |  |
| `update-flow-permissions` | --aws-account-id --flow-id | Arn, Permissions, FlowId |  |
| `update-inbound-connector` | --aws-account-id --inbound-connector-id | InboundConnectorId, Arn, InboundConnectorStatus, LastUpdatedTime |  |
| `update-inbound-connector-application-associations` | --aws-account-id --inbound-connector-id |  |  |
| `update-knowledge-base` | --aws-account-id --knowledge-base-id | KnowledgeBaseArn, KnowledgeBaseId |  |
| `update-knowledge-base-permissions` | --aws-account-id --knowledge-base-id | KnowledgeBaseArn, KnowledgeBaseId, Permissions |  |
| `update-knowledge-base-refresh-schedule` | --aws-account-id --knowledge-base-id --schedule-id | ScheduleId, KnowledgeBaseArn |  |
