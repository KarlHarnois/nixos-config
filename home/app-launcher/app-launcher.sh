main() {
  local selection
  selection=$(launchable_apps | sort --field-separator=$'\t' --key=1,1 --ignore-case | pick_app)
  launch "${selection#*$'\t'}"
}

launch() {
  systemd-run --user --quiet --collect --setenv=PATH sh -c "$1"
}

launchable_apps() {
  desktop_files | awk --file "$DESKTOP_ENTRY_FILTER"
}

desktop_files() {
  local dir
  application_dirs | while read -r dir; do
    if [[ -d $dir ]]; then
      find -L "$dir" -name '*.desktop' -printf "%P\t$dir/%P\n"
    fi
  done
}

application_dirs() {
  local data_dirs
  IFS=: read -ra data_dirs <<<"${XDG_DATA_HOME:-$HOME/.local/share}:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
  printf '%s/applications\n' "${data_dirs[@]}"
}

pick_app() {
  fzf \
    --delimiter=$'\t' \
    --with-nth=1 \
    --header=Apps \
    --layout=reverse \
    --cycle
}

main
