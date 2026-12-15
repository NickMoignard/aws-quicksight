# Dashboards

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `create-analysis` | --aws-account-id --analysis-id --name | Arn, AnalysisId, CreationStatus |  |
| `create-dashboard` | --aws-account-id --dashboard-id --name | Arn, VersionArn, DashboardId, CreationStatus |  |
| `delete-analysis` | --aws-account-id --analysis-id | Arn, AnalysisId, DeletionTime |  |
| `delete-dashboard` | --aws-account-id --dashboard-id | Arn, DashboardId |  |
| `describe-analysis` | --aws-account-id --analysis-id | Analysis |  |
| `describe-analysis-definition` | --aws-account-id --analysis-id | AnalysisId, Name, Errors, ResourceStatus, ThemeArn, Definition |  |
| `describe-analysis-permissions` | --aws-account-id --analysis-id | AnalysisId, AnalysisArn, Permissions |  |
| `describe-dashboard` | --aws-account-id --dashboard-id | Dashboard |  |
| `describe-dashboard-definition` | --aws-account-id --dashboard-id | DashboardId, Errors, Name, ResourceStatus, ThemeArn, Definition, DashboardPublishOptions |  |
| `describe-dashboard-permissions` | --aws-account-id --dashboard-id | DashboardId, DashboardArn, Permissions, LinkSharingConfiguration |  |
| `describe-dashboard-snapshot-job` | --aws-account-id --dashboard-id --snapshot-job-id | AwsAccountId, DashboardId, SnapshotJobId, UserConfiguration, SnapshotConfiguration, Arn, JobStatus, CreatedTime, LastUpdatedTime |  |
| `describe-dashboard-snapshot-job-result` | --aws-account-id --dashboard-id --snapshot-job-id | Arn, JobStatus, CreatedTime, LastUpdatedTime, Result, ErrorInfo |  |
| `generate-embed-url-for-anonymous-user` | --aws-account-id --namespace --authorized-resource-arns --experience-configuration | EmbedUrl, AnonymousUserArn |  |
| `generate-embed-url-for-registered-user` | --aws-account-id --user-arn --experience-configuration | EmbedUrl |  |
| `generate-embed-url-for-registered-user-with-identity` | --aws-account-id --experience-configuration | EmbedUrl |  |
| `get-dashboard-embed-url` | --aws-account-id --dashboard-id --identity-type | EmbedUrl |  |
| `get-session-embed-url` | --aws-account-id | EmbedUrl |  |
| `list-analyses` | --aws-account-id | AnalysisSummaryList | auto |
| `list-dashboard-versions` | --aws-account-id --dashboard-id | DashboardVersionSummaryList | auto |
| `list-dashboards` | --aws-account-id | DashboardSummaryList | auto |
| `restore-analysis` | --aws-account-id --analysis-id | Arn, AnalysisId, RestorationFailedFolderArns |  |
| `search-analyses` | --aws-account-id --filters | AnalysisSummaryList | auto |
| `search-dashboards` | --aws-account-id --filters | DashboardSummaryList | auto |
| `start-dashboard-snapshot-job` | --aws-account-id --dashboard-id --snapshot-job-id --snapshot-configuration | Arn, SnapshotJobId |  |
| `start-dashboard-snapshot-job-schedule` | --aws-account-id --dashboard-id --schedule-id |  |  |
| `update-analysis` | --aws-account-id --analysis-id --name | Arn, AnalysisId, UpdateStatus |  |
| `update-analysis-permissions` | --aws-account-id --analysis-id | AnalysisArn, AnalysisId, Permissions |  |
| `update-dashboard` | --aws-account-id --dashboard-id --name | Arn, VersionArn, DashboardId, CreationStatus |  |
| `update-dashboard-links` | --aws-account-id --dashboard-id --link-entities | DashboardArn, LinkEntities |  |
| `update-dashboard-permissions` | --aws-account-id --dashboard-id | DashboardArn, DashboardId, Permissions, LinkSharingConfiguration |  |
| `update-dashboard-published-version` | --aws-account-id --dashboard-id --version-number | DashboardId, DashboardArn |  |
