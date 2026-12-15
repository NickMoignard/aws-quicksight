# Topics

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `batch-create-topic-reviewed-answer` | --aws-account-id --topic-id --answers | TopicId, TopicArn, SucceededAnswers, InvalidAnswers |  |
| `batch-delete-topic-reviewed-answer` | --aws-account-id --topic-id | TopicId, TopicArn, SucceededAnswers, InvalidAnswers |  |
| `create-topic` | --aws-account-id --topic-id --topic | Arn, TopicId, RefreshArn |  |
| `create-topic-refresh-schedule` | --aws-account-id --topic-id --dataset-arn --refresh-schedule | TopicId, TopicArn, DatasetArn |  |
| `create-topic-v2` | --aws-account-id --topic-id --topic | Arn, TopicId |  |
| `delete-default-q-business-application` | --aws-account-id |  |  |
| `delete-topic` | --aws-account-id --topic-id | Arn, TopicId |  |
| `delete-topic-refresh-schedule` | --aws-account-id --topic-id --dataset-id | TopicId, TopicArn, DatasetArn |  |
| `delete-topic-v2` | --aws-account-id --topic-id | Arn, TopicId |  |
| `describe-dashboards-qa-configuration` | --aws-account-id | DashboardsQAStatus |  |
| `describe-default-q-business-application` | --aws-account-id | ApplicationId |  |
| `describe-q-personalization-configuration` | --aws-account-id | PersonalizationMode |  |
| `describe-quick-sight-q-search-configuration` | --aws-account-id | QSearchStatus |  |
| `describe-topic` | --aws-account-id --topic-id | Arn, TopicId, Topic, CustomInstructions |  |
| `describe-topic-permissions` | --aws-account-id --topic-id | TopicId, TopicArn, Permissions |  |
| `describe-topic-permissions-v2` | --aws-account-id --topic-id | TopicId, TopicArn, Permissions |  |
| `describe-topic-refresh` | --aws-account-id --topic-id --refresh-id | RefreshDetails |  |
| `describe-topic-refresh-schedule` | --aws-account-id --topic-id --dataset-id | TopicId, TopicArn, DatasetArn, RefreshSchedule |  |
| `describe-topic-v2` | --aws-account-id --topic-id | Arn, TopicId, Topic, CustomInstructions |  |
| `list-topic-refresh-schedules` | --aws-account-id --topic-id | TopicId, TopicArn, RefreshSchedules |  |
| `list-topic-reviewed-answers` | --aws-account-id --topic-id | TopicId, TopicArn, Answers |  |
| `list-topics` | --aws-account-id | TopicsSummaries | token |
| `list-topics-v2` | --aws-account-id | TopicSummaryList | auto |
| `predict-qa-results` | --aws-account-id --query-text | PrimaryResult, AdditionalResults |  |
| `search-topics` | --aws-account-id --filters | TopicSummaryList | auto |
| `search-topics-v2` | --aws-account-id --filters | TopicSummaryList | auto |
| `update-dashboards-qa-configuration` | --aws-account-id --dashboards-qa-status | DashboardsQAStatus |  |
| `update-default-q-business-application` | --aws-account-id --application-id |  |  |
| `update-q-personalization-configuration` | --aws-account-id --personalization-mode | PersonalizationMode |  |
| `update-quick-sight-q-search-configuration` | --aws-account-id --q-search-status | QSearchStatus |  |
| `update-topic` | --aws-account-id --topic-id --topic | TopicId, Arn, RefreshArn |  |
| `update-topic-permissions` | --aws-account-id --topic-id | TopicId, TopicArn, Permissions |  |
| `update-topic-permissions-v2` | --aws-account-id --topic-id | TopicId, TopicArn, Permissions |  |
| `update-topic-refresh-schedule` | --aws-account-id --topic-id --dataset-id --refresh-schedule | TopicId, TopicArn, DatasetArn |  |
| `update-topic-v2` | --aws-account-id --topic-id --topic | Arn, TopicId |  |
