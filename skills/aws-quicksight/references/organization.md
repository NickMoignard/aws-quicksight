# Organization

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `create-folder` | --aws-account-id --folder-id | Arn, FolderId |  |
| `create-folder-membership` | --aws-account-id --folder-id --member-id --member-type | FolderMember |  |
| `create-space` | --aws-account-id --space-id --name | spaceId, spaceArn |  |
| `delete-folder` | --aws-account-id --folder-id | Arn, FolderId |  |
| `delete-folder-membership` | --aws-account-id --folder-id --member-id --member-type |  |  |
| `delete-space` | --aws-account-id --space-id | spaceId, spaceArn |  |
| `describe-folder` | --aws-account-id --folder-id | Folder |  |
| `describe-folder-permissions` | --aws-account-id --folder-id | FolderId, Arn, Permissions | auto |
| `describe-folder-resolved-permissions` | --aws-account-id --folder-id | FolderId, Arn, Permissions | auto |
| `describe-resource-permissions` | --aws-account-id | RoleType, CustomerManagedRoleArn |  |
| `describe-space` | --aws-account-id --space-id | spaceId, spaceArn, Space, Contributors |  |
| `describe-space-permissions` | --aws-account-id --space-id | spaceId, spaceArn, Permissions |  |
| `list-folder-members` | --aws-account-id --folder-id | FolderMemberList | auto |
| `list-folders` | --aws-account-id | FolderSummaryList | auto |
| `list-folders-for-resource` | --aws-account-id --resource-arn | Folders | auto |
| `list-space-resources` | --aws-account-id --space-id | spaceId, spaceArn, SpaceResources |  |
| `list-spaces` | --aws-account-id | spaceId, spaceArn, SpaceSummaries | token |
| `list-tags-for-resource` | --resource-arn | Tags |  |
| `search-folders` | --aws-account-id --filters | FolderSummaryList | auto |
| `search-spaces` | --aws-account-id --filters | spaceId, spaceArn, SpaceSummaries | token |
| `tag-resource` | --resource-arn --tags |  |  |
| `untag-resource` | --resource-arn --tag-keys |  |  |
| `update-folder` | --aws-account-id --folder-id --name | Arn, FolderId |  |
| `update-folder-permissions` | --aws-account-id --folder-id | Arn, FolderId, Permissions |  |
| `update-resource-permissions` | --aws-account-id --role-type --customer-managed-role-arn | RoleType, CustomerManagedRoleArn |  |
| `update-space` | --aws-account-id --space-id | spaceId, spaceArn |  |
| `update-space-permissions` | --aws-account-id --space-id | spaceId, spaceArn, permissions, requestId |  |
| `update-space-resources` | --aws-account-id --space-id | spaceId, spaceArn, FailedResourceOperations |  |
