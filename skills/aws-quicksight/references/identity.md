# Identity

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `batch-describe-user-limits` | --account-id | userLimits, errors |  |
| `create-custom-permissions` | --aws-account-id --custom-permissions-name | Arn |  |
| `create-group` | --group-name --aws-account-id --namespace | Group |  |
| `create-group-membership` | --member-name --group-name --aws-account-id --namespace | GroupMember |  |
| `create-iam-policy-assignment` | --aws-account-id --assignment-name --assignment-status --namespace | AssignmentName, AssignmentId, AssignmentStatus, PolicyArn, Identities |  |
| `create-limits-profile` | --account-id --profile-name --resource-limits --client-token | arn, profileId |  |
| `create-namespace` | --aws-account-id --namespace --identity-store | Arn, Name, CapacityRegion, CreationStatus, IdentityStore |  |
| `create-role-membership` | --member-name --aws-account-id --namespace --role |  |  |
| `delete-account-custom-permission` | --aws-account-id |  |  |
| `delete-custom-permissions` | --aws-account-id --custom-permissions-name | Arn |  |
| `delete-group` | --group-name --aws-account-id --namespace |  |  |
| `delete-group-membership` | --member-name --group-name --aws-account-id --namespace |  |  |
| `delete-iam-policy-assignment` | --aws-account-id --assignment-name --namespace | AssignmentName |  |
| `delete-limits-profile` | --profile-id --account-id | arn |  |
| `delete-namespace` | --aws-account-id --namespace |  |  |
| `delete-role-custom-permission` | --role --aws-account-id --namespace |  |  |
| `delete-role-membership` | --member-name --role --aws-account-id --namespace |  |  |
| `delete-user` | --user-name --aws-account-id --namespace |  |  |
| `delete-user-by-principal-id` | --principal-id --aws-account-id --namespace |  |  |
| `delete-user-custom-permission` | --user-name --aws-account-id --namespace |  |  |
| `describe-account-custom-permission` | --aws-account-id | CustomPermissionsName |  |
| `describe-custom-permissions` | --aws-account-id --custom-permissions-name | CustomPermissions |  |
| `describe-group` | --group-name --aws-account-id --namespace | Group |  |
| `describe-group-membership` | --member-name --group-name --aws-account-id --namespace | GroupMember |  |
| `describe-iam-policy-assignment` | --aws-account-id --assignment-name --namespace | IAMPolicyAssignment |  |
| `describe-limits-profile` | --profile-id --account-id | profile |  |
| `describe-namespace` | --aws-account-id --namespace | Namespace |  |
| `describe-role-custom-permission` | --role --aws-account-id --namespace | CustomPermissionsName |  |
| `describe-self-upgrade-configuration` | --aws-account-id --namespace | SelfUpgradeConfiguration |  |
| `describe-user` | --user-name --aws-account-id --namespace | User |  |
| `list-custom-permissions` | --aws-account-id | CustomPermissionsList | auto |
| `list-group-memberships` | --group-name --aws-account-id --namespace | GroupMemberList | auto |
| `list-groups` | --aws-account-id --namespace | GroupList | auto |
| `list-iam-policy-assignments` | --aws-account-id --namespace | IAMPolicyAssignments | auto |
| `list-iam-policy-assignments-for-user` | --aws-account-id --user-name --namespace | ActiveAssignments | auto |
| `list-limits-profiles` | --account-id | profiles | auto |
| `list-namespaces` | --aws-account-id | Namespaces | auto |
| `list-role-memberships` | --role --aws-account-id --namespace | MembersList | auto |
| `list-self-upgrades` | --aws-account-id --namespace | SelfUpgradeRequestDetails | token |
| `list-user-groups` | --user-name --aws-account-id --namespace | GroupList | auto |
| `list-users` | --aws-account-id --namespace | UserList | auto |
| `list-users-index-capacity` | --aws-account-id | users, requestId |  |
| `register-user` | --identity-type --email --user-role --aws-account-id --namespace | User, UserInvitationUrl |  |
| `search-groups` | --aws-account-id --namespace --filters | GroupList | auto |
| `update-account-custom-permission` | --custom-permissions-name --aws-account-id |  |  |
| `update-custom-permissions` | --aws-account-id --custom-permissions-name | Arn |  |
| `update-group` | --group-name --aws-account-id --namespace | Group |  |
| `update-iam-policy-assignment` | --aws-account-id --assignment-name --namespace | AssignmentName, AssignmentId, PolicyArn, Identities, AssignmentStatus |  |
| `update-limits-profile` | --profile-id --account-id | arn |  |
| `update-role-custom-permission` | --custom-permissions-name --role --aws-account-id --namespace |  |  |
| `update-self-upgrade` | --aws-account-id --namespace --upgrade-request-id --action | SelfUpgradeRequestDetail |  |
| `update-self-upgrade-configuration` | --aws-account-id --namespace --self-upgrade-status |  |  |
| `update-user` | --user-name --aws-account-id --namespace --email --role | User |  |
| `update-user-custom-permission` | --user-name --aws-account-id --namespace --custom-permissions-name |  |  |
