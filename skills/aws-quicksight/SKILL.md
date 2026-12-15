---
name: aws-quicksight
description: QuickSight via AWS CLI. Use for live asset discovery, dashboard or analysis definitions, dataset lineage and refreshes, permissions, administration, or when another skill needs a QuickSight API operation.
---

# AWS QuickSight

## Choose a command

Open the guide for the task. Each row gives the subcommand, required flags, response keys and pagination mode. For an exact command, search `references/` with `rg -F 'describe-data-set'` or the relevant name.

| Task | Guide |
|---|---|
| Dashboards, analyses, versions, snapshots, embedding | [Dashboards](references/dashboards.md) |
| Datasets, sources, VPC connections, SPICE, ingestion and refresh schedules | [Data](references/data.md) |
| Asset bundle import or export, templates, themes, brands | [Publishing](references/publishing.md) |
| Folders, inherited permissions, spaces, tags, resource permissions | [Organization](references/organization.md) |
| Users, groups, roles, namespaces, IAM assignments, custom permissions, limits and self-upgrades | [Identity](references/identity.md) |
| Approval policies, access control, OAuth, identity propagation, DLP, public sharing and IP restrictions | [Security](references/security.md) |
| Q topics, reviewed answers, Q&A settings and predictions | [Topics](references/topics.md) |
| Agents, apps, flows, connectors, knowledge bases and automation | [Apps](references/apps.md) |
| Subscription, customization and account settings | [Account](references/account.md) |

For direct sharing, look up the asset's own permissions command.

## Run the request

1. Resolve the target account and region from the request, ARN or AWS configuration. Use the selected credential chain or export `AWS_PROFILE` for a named profile. Check the caller with `aws sts get-caller-identity`. Use its account as the target only for same-account work.
2. Resolve names with `list-*` or `search-*`. Match the ID or ARN before choosing among duplicate names. For example, with `account` and `region` set, run
   ```sh
   aws quicksight list-dashboards --aws-account-id "$account" --region "$region" \
     --query 'DashboardSummaryList[].{Name:Name,Id:DashboardId,Arn:Arn}' --output json --no-cli-pager
   ```
3. Use `aws quicksight COMMAND help` for option shapes and conditions. The guides cover AWS CLI 2.44.0. Check `aws quicksight help` for version differences. For large definitions, use the detail workflow below. For a write, check the input shape and supply only intended request fields. Dashboard, analysis and template creation or updates need a source entity or definition.
4. Read every relevant page for inventories. Leave automatic pagination enabled. For manual pagination, keep the token in the query. Check batch errors and follow asynchronous jobs with the matching describe command until terminal status. Verify changes by reading back the affected resource. For dashboards, check the published version separately.

## Inspect a dashboard, analysis or dataset

For metadata such as an ARN or status, use a narrow query on the ordinary describe command. **For detailed inspection, always split the full YAML with [yamlx](https://github.com/NickMoignard/yamlx) in a fresh temporary directory.** Run [detail.sh](scripts/detail.sh) from this skill directory with `kind` set to `dashboard`, `analysis` or `dataset`. Pass an optional dashboard version as the fifth argument.

```sh
work=$(sh ./scripts/detail.sh "$kind" "$id" "$account" "$region") || exit 1
head -60 "$work/tree/root.yml"
rg -l 'DataSetIdentifierDeclarations|CalculatedFields|PhysicalTableMap|CustomSql' "$work/tree"
```

The helper fetches the dashboard or analysis definition, or the full dataset. Follow `!include` paths relative to each file and inspect only matching branches. Check `Errors` and `ResourceStatus` before treating a missing field as absent.

- For a visual, follow the sheet and visual IDs to field references. Resolve each dataset identifier through `DataSetIdentifierDeclarations` to its ARN.
- For lineage, run the helper again with the dataset ID. Follow logical table sources and transforms to physical tables, SQL sidecars and data source ARNs. Trace parent datasets by ID.
- For an existing YAML file, create a private directory with `work=$(mktemp -d)` and run `yamlx split "$file" --preset quicksight --out-dir "$work/tree" --no-input`.

Keep the original and split files private. Use `yamlx join "$work/tree"` if a downstream tool needs plain YAML. After recording the relevant IDs, paths and findings, remove each temporary directory created for the task.
