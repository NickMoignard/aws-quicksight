# Account

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `create-account-customization` | --aws-account-id --account-customization | Arn, AwsAccountId, Namespace, AccountCustomization |  |
| `create-account-subscription` | --authentication-method --aws-account-id --account-name --notification-email | SignupResponse |  |
| `delete-account-customization` | --aws-account-id |  |  |
| `delete-account-subscription` | --aws-account-id |  |  |
| `describe-account-customization` | --aws-account-id | Arn, AwsAccountId, Namespace, AccountCustomization |  |
| `describe-account-settings` | --aws-account-id | AccountSettings |  |
| `describe-account-subscription` | --aws-account-id | AccountInfo |  |
| `update-account-customization` | --aws-account-id --account-customization | Arn, AwsAccountId, Namespace, AccountCustomization |  |
| `update-account-settings` | --aws-account-id --default-namespace |  |  |
