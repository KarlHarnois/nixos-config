main() {
  local items
  items=$(rmap --json item list) || exit_with_rmap_error "$items" "$?"

  table_file=$(mktemp --suffix=.json)
  trap 'rm -f "$table_file"' EXIT

  jq --from-file "$EPIC_PROGRESS_FILTER" <<<"$items" >"$table_file"
  tw -f json "$table_file"
}

exit_with_rmap_error() {
  local message
  message=$(jq --raw-output '.error.message' <<<"$1")
  echo "epics: $message" >&2
  exit "$2"
}

main
