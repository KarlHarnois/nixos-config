BEGIN {
  FS = "\t"
  MAIN_GROUP = "Desktop Entry"
  split("New Window;Preferences", hidden_action_list, ";")
  for (i in hidden_action_list) hidden_actions[hidden_action_list[i]] = 1
}

{
  desktop_id = $1
  gsub("/", "-", desktop_id)
  if (desktop_id in seen) next
  seen[desktop_id] = 1
  read_entry($2)
  if (is_launchable()) print_entry()
}

function read_entry(path,    line, group) {
  delete names
  delete commands
  hidden = 0
  runs_in_terminal = 0
  action_list = ""
  while ((getline line < path) > 0) {
    if (line ~ /^\[.*\]$/) group = substr(line, 2, length(line) - 2)
    else read_key(group, line)
  }
  close(path)
}

function read_key(group, line,    separator, key, value) {
  separator = index(line, "=")
  key = substr(line, 1, separator - 1)
  value = substr(line, separator + 1)
  if (key == "Name" && !(group in names)) names[group] = value
  else if (key == "Exec") commands[group] = value
  else if (group == MAIN_GROUP) read_main_key(key, value)
}

function read_main_key(key, value) {
  if (key == "Actions") action_list = value
  else if (key == "Terminal") runs_in_terminal = (value == "true")
  else if ((key == "NoDisplay" || key == "Hidden") && value == "true") hidden = 1
  else if (key == "Type" && value != "Application") hidden = 1
}

function is_launchable() {
  return is_complete(MAIN_GROUP) && !hidden
}

function is_complete(group) {
  return (group in names) && (group in commands)
}

function print_entry(    actions, count, i) {
  print names[MAIN_GROUP] "\t" launch_command(MAIN_GROUP)
  count = split(action_list, actions, ";")
  for (i = 1; i <= count; i++) print_action("Desktop Action " actions[i])
}

function print_action(group) {
  if (is_complete(group) && !(names[group] in hidden_actions))
    print names[MAIN_GROUP] " (" names[group] ")\t" launch_command(group)
}

function launch_command(group,    command) {
  command = commands[group]
  gsub(/ *%[fFuUick]/, "", command)
  gsub(/%%/, "%", command)
  return runs_in_terminal ? "xdg-terminal-exec " command : command
}
