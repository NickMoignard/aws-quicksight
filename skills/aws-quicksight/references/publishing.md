# Publishing

AWS CLI 2.44.0. Flags follow the CLI synopsis. Check conditional inputs in help. Responses omit `Status`, `RequestId` and `NextToken`. A blank response cell means no other top-level fields.

Pages marked auto use CLI pagination. For token, repeat with `--next-token` until the service stops returning `NextToken`.

| Command | Required flags | Response keys | Pages |
|---|---|---|---|
| `create-brand` | --aws-account-id --brand-id | BrandDetail, BrandDefinition |  |
| `create-template` | --aws-account-id --template-id | Arn, VersionArn, TemplateId, CreationStatus |  |
| `create-template-alias` | --aws-account-id --template-id --alias-name --template-version-number | TemplateAlias |  |
| `create-theme` | --aws-account-id --theme-id --name --base-theme-id --configuration | Arn, VersionArn, ThemeId, CreationStatus |  |
| `create-theme-alias` | --aws-account-id --theme-id --alias-name --theme-version-number | ThemeAlias |  |
| `delete-brand` | --aws-account-id --brand-id |  |  |
| `delete-brand-assignment` | --aws-account-id |  |  |
| `delete-template` | --aws-account-id --template-id | Arn, TemplateId |  |
| `delete-template-alias` | --aws-account-id --template-id --alias-name | TemplateId, AliasName, Arn |  |
| `delete-theme` | --aws-account-id --theme-id | Arn, ThemeId |  |
| `delete-theme-alias` | --aws-account-id --theme-id --alias-name | AliasName, Arn, ThemeId |  |
| `describe-asset-bundle-export-job` | --aws-account-id --asset-bundle-export-job-id | JobStatus, DownloadUrl, Errors, Arn, CreatedTime, AssetBundleExportJobId, AwsAccountId, ResourceArns, IncludeAllDependencies, ExportFormat, CloudFormationOverridePropertyConfiguration, IncludePermissions, IncludeTags, ValidationStrategy, Warnings, IncludeFolderMemberships, IncludeFolderMembers |  |
| `describe-asset-bundle-import-job` | --aws-account-id --asset-bundle-import-job-id | JobStatus, Errors, RollbackErrors, Arn, CreatedTime, AssetBundleImportJobId, AwsAccountId, AssetBundleImportSource, OverrideParameters, FailureAction, OverridePermissions, OverrideTags, OverrideValidationStrategy, Warnings |  |
| `describe-brand` | --aws-account-id --brand-id | BrandDetail, BrandDefinition |  |
| `describe-brand-assignment` | --aws-account-id | BrandArn |  |
| `describe-brand-published-version` | --aws-account-id --brand-id | BrandDetail, BrandDefinition |  |
| `describe-template` | --aws-account-id --template-id | Template |  |
| `describe-template-alias` | --aws-account-id --template-id --alias-name | TemplateAlias |  |
| `describe-template-definition` | --aws-account-id --template-id | Name, TemplateId, Errors, ResourceStatus, ThemeArn, Definition |  |
| `describe-template-permissions` | --aws-account-id --template-id | TemplateId, TemplateArn, Permissions |  |
| `describe-theme` | --aws-account-id --theme-id | Theme |  |
| `describe-theme-alias` | --aws-account-id --theme-id --alias-name | ThemeAlias |  |
| `describe-theme-permissions` | --aws-account-id --theme-id | ThemeId, ThemeArn, Permissions |  |
| `list-asset-bundle-export-jobs` | --aws-account-id | AssetBundleExportJobSummaryList | auto |
| `list-asset-bundle-import-jobs` | --aws-account-id | AssetBundleImportJobSummaryList | auto |
| `list-brands` | --aws-account-id | Brands | auto |
| `list-template-aliases` | --aws-account-id --template-id | TemplateAliasList | auto |
| `list-template-versions` | --aws-account-id --template-id | TemplateVersionSummaryList | auto |
| `list-templates` | --aws-account-id | TemplateSummaryList | auto |
| `list-theme-aliases` | --aws-account-id --theme-id | ThemeAliasList | token |
| `list-theme-versions` | --aws-account-id --theme-id | ThemeVersionSummaryList | auto |
| `list-themes` | --aws-account-id | ThemeSummaryList | auto |
| `start-asset-bundle-export-job` | --aws-account-id --asset-bundle-export-job-id --resource-arns --export-format | Arn, AssetBundleExportJobId |  |
| `start-asset-bundle-import-job` | --aws-account-id --asset-bundle-import-job-id | Arn, AssetBundleImportJobId |  |
| `update-brand` | --aws-account-id --brand-id | BrandDetail, BrandDefinition |  |
| `update-brand-assignment` | --aws-account-id --brand-arn | BrandArn |  |
| `update-brand-published-version` | --aws-account-id --brand-id --version-id | VersionId |  |
| `update-template` | --aws-account-id --template-id | TemplateId, Arn, VersionArn, CreationStatus |  |
| `update-template-alias` | --aws-account-id --template-id --alias-name --template-version-number | TemplateAlias |  |
| `update-template-permissions` | --aws-account-id --template-id | TemplateId, TemplateArn, Permissions |  |
| `update-theme` | --aws-account-id --theme-id --base-theme-id | ThemeId, Arn, VersionArn, CreationStatus |  |
| `update-theme-alias` | --aws-account-id --theme-id --alias-name --theme-version-number | ThemeAlias |  |
| `update-theme-permissions` | --aws-account-id --theme-id | ThemeId, ThemeArn, Permissions |  |

For `start-asset-bundle-import-job`, supply an S3 source with `--asset-bundle-import-source` or a local ZIP with `--asset-bundle-import-source-bytes fileb://bundle.zip`.
