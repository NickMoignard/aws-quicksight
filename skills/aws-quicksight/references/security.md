# Security

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `batch-delete-policy-assignment-by-policy` | --account-id --policy-arn --principal-arns | PolicyArn, Success, Errors |  |
| `batch-put-policy-assignment-by-policy` | --account-id --policy-arn --assignments | PolicyArn, Success, Errors |  |
| `create-access-control-application` | --aws-account-id --application-id --name --namespace --authentication-type --idp-authorizing-configuration --quick-authentication-configuration | ApplicationId, Arn, AccessControlApplicationStatus, CreatedTime, TenantUrl, IdcApplicationArn, QuickAuthenticationConfiguration |  |
| `create-access-control-application-secret` | --aws-account-id --application-id --client-secret-configuration | ClientSecretId, CreatedAt |  |
| `create-approval-policy` | --policy-id --name --actions --asset-types --applicable-to --approval-groups | Policy |  |
| `create-dlp-setting` | --aws-account-id --dlp-setting-id --name --provider-type --provider-config --provider-outage-action --enabled | Arn, DlpSettingId |  |
| `create-o-auth-client-application` | --aws-account-id --o-auth-client-application-id --name --o-auth-client-authentication-type --client-id --client-secret --o-auth-token-endpoint-url | Arn, OAuthClientApplicationId, CreationStatus |  |
| `delete-access-control-application` | --aws-account-id | ApplicationId |  |
| `delete-access-control-application-secret` | --aws-account-id --application-id --client-secret-id |  |  |
| `delete-approval-policy` | --policy-id |  |  |
| `delete-dlp-setting` | --aws-account-id --dlp-setting-id | Arn, DlpSettingId |  |
| `delete-identity-propagation-config` | --aws-account-id --service |  |  |
| `delete-o-auth-client-application` | --aws-account-id --o-auth-client-application-id | Arn, OAuthClientApplicationId |  |
| `delete-policy-assignment` | --account-id --policy-arn --principal-arn |  |  |
| `describe-access-control-application` | --aws-account-id --application-id | AccessControlApplication |  |
| `describe-approval-policy` | --policy-id | Policy |  |
| `describe-dlp-setting` | --aws-account-id --dlp-setting-id | DlpSetting |  |
| `describe-ip-restriction` | --aws-account-id | AwsAccountId, IpRestrictionRuleMap, VpcIdRestrictionRuleMap, VpcEndpointIdRestrictionRuleMap, Enabled |  |
| `describe-key-registration` | --aws-account-id | AwsAccountId, KeyRegistration, QDataKey |  |
| `describe-o-auth-client-application` | --aws-account-id --o-auth-client-application-id | OAuthClientApplication |  |
| `get-identity-context` | --aws-account-id --user-identifier | Context |  |
| `get-policy-assignment` | --account-id --policy-type --principal-arn | PolicyArn, PolicyName, UpdatedAt, Revision |  |
| `list-access-control-applications` | --aws-account-id | AccessControlApplications | auto |
| `list-approval-policies` |  | Policies | auto |
| `list-dlp-settings` | --aws-account-id | DlpSettingSummaries | auto |
| `list-identity-propagation-configs` | --aws-account-id | Services | token |
| `list-o-auth-client-applications` | --aws-account-id | OAuthClientApplications | auto |
| `list-principals-for-policy` | --account-id --policy-arn | Principals | auto |
| `put-policy-assignment` | --account-id --policy-arn --principal-arn | PolicyArn, ReplacedPolicyArn, Revision |  |
| `update-access-control-application` | --aws-account-id --application-id | ApplicationId, Arn, AccessControlApplicationStatus, LastUpdatedTime |  |
| `update-access-control-application-secret` | --aws-account-id --application-id --client-secret-id | ClientSecretId, UpdatedAt, RegionalSecretManagerArns |  |
| `update-application-with-token-exchange-grant` | --aws-account-id --namespace |  |  |
| `update-approval-policy` | --policy-id | Policy |  |
| `update-dlp-setting` | --aws-account-id --dlp-setting-id | Arn, DlpSettingId |  |
| `update-identity-propagation-config` | --aws-account-id --service |  |  |
| `update-ip-restriction` | --aws-account-id | AwsAccountId |  |
| `update-key-registration` | --aws-account-id --key-registration | FailedKeyRegistration, SuccessfulKeyRegistration |  |
| `update-o-auth-client-application` | --aws-account-id --o-auth-client-application-id --name | Arn, OAuthClientApplicationId, UpdateStatus |  |
| `update-public-sharing-settings` | --aws-account-id |  |  |
