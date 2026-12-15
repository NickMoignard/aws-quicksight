# AWS QuickSight

An agent skill for navigating QuickSight through the AWS CLI. Nine guides cover 327 operations in AWS CLI 2.44.0, including required flags, response fields and pagination. For detailed questions, the skill uses [yamlx](https://github.com/NickMoignard/yamlx) to split a dashboard, analysis or dataset into small files the agent can inspect individually.

## Install

Run these commands where your agent runs. You need [Node.js and npm](https://nodejs.org/) for `npx`, [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) for QuickSight, and a POSIX shell for the detail helper. On Windows, use WSL. The skill uses `rg` from [ripgrep](https://github.com/BurntSushi/ripgrep) for file searches.

### 1. Install yamlx

With Homebrew, run

```sh
brew install NickMoignard/tap/yamlx
```

Alternatively, use Go and put your Go binary directory on `PATH`.

```sh
go install github.com/NickMoignard/yamlx/cmd/yamlx@latest
```

Verify the tools in the agent's shell. The yamlx help should list the `quicksight` preset.

```sh
aws --version
yamlx split --help
rg --version
```

### 2. Add the skill

From your project directory, run the [Vercel Skills CLI](https://github.com/vercel-labs/skills) and select your agent when prompted.

```sh
npx skills add NickMoignard/aws-quicksight --skill aws-quicksight
```

For a global install across projects, add `-g`. To check discovery without installing, run

```sh
npx skills add NickMoignard/aws-quicksight --list
```

### 3. Check AWS access

Offline command lookup needs no credentials. For live queries, select your usual AWS profile and QuickSight region. Verify the caller with `aws sts get-caller-identity`. The role needs permission for each operation you request. Start with read-only access for inspection.

## Try it

- "Which command lists refresh schedules for a dataset? Show the required flags without calling AWS."
- "Find the published version of the Sales dashboard in my selected region."
- "Trace the Revenue visual to its dataset and source tables. Show the calculation and any filters."

## What runs locally

The [detail helper](skills/aws-quicksight/scripts/detail.sh) calls one of `describe-dashboard-definition`, `describe-analysis-definition` or `describe-data-set`. It writes the response and split tree to a private temporary directory and prints its path. These files can contain SQL, resource identifiers and business logic. The skill instructs the agent to remove the directory after inspection. If you run the helper yourself, remove the directory when finished.

The [skill](skills/aws-quicksight/SKILL.md) also indexes operations that change AWS resources. Review proposed changes before running them.
