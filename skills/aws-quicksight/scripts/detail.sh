#!/bin/sh
set -eu
umask 077
usage() {
  echo 'Usage: detail.sh dashboard|analysis|dataset ID ACCOUNT REGION [DASHBOARD_VERSION]' >&2
  exit 2
}
[ "$#" -eq 4 ] || { [ "$#" -eq 5 ] && [ "$1" = dashboard ]; } || usage
case "$1" in
  dashboard) op=describe-dashboard-definition; flag=--dashboard-id ;;
  analysis) op=describe-analysis-definition; flag=--analysis-id ;;
  dataset) op=describe-data-set; flag=--data-set-id ;;
  *) usage ;;
esac
command -v yamlx >/dev/null || { echo 'Install https://github.com/NickMoignard/yamlx first' >&2; exit 1; }
work=$(mktemp -d "${TMPDIR:-/tmp}/quicksight.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
trap 'exit 1' HUP INT TERM
version=${5-}
set -- quicksight "$op" "$flag" "$2" --aws-account-id "$3" --region "$4" --no-cli-pager --output yaml
if [ -n "$version" ]; then set -- "$@" --version-number "$version"; fi
aws "$@" > "$work/response.yml"
yamlx split "$work/response.yml" --preset quicksight --out-dir "$work/tree" --no-input >&2
test -s "$work/tree/root.yml"
trap - EXIT HUP INT TERM
printf '%s\n' "$work"
