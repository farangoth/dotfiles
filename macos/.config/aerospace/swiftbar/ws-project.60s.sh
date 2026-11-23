#!/bin/bash
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideLastUpdated>true</swiftbar.hideLastUpdated>
# <swiftbar.hideDisablePlugin>true</swiftbar.hideDisablePlugin>
#
# SwiftBar menu for ws-project. The "60s" in the filename is the refresh timer; each tick also
# runs `ws-project sync` (autosave). Workspace changes refresh it immediately via swiftbar://.

WP="${WS_PROJECT:-$HOME/.config/aerospace/bin/ws-project}"
export NO_BAR_REFRESH=1                  # sync must not ask SwiftBar to refresh this very plugin
"$WP" sync >/dev/null 2>&1

cur=$("$WP" current)
echo "◧ ${cur//_/ }"
echo "---"

others=()
while IFS='|' read -r name count; do
  [ -z "$name" ] && continue
  if [ "$name" = "$cur" ]; then
    echo "✓ ${name//_/ } ($count windows)"
  else
    echo "${name//_/ } ($count) | bash=$WP param1=switch param2=$name terminal=false refresh=true"
    others+=("$name")
  fi
done < <("$WP" list)

echo "---"
echo "Back to previous | bash=$WP param1=back terminal=false refresh=true"
echo "New project… | bash=$WP param1=new terminal=false refresh=true"
echo "Rename current… | bash=$WP param1=rename terminal=false refresh=true"
if [ ${#others[@]} -gt 0 ]; then
  echo "Delete project (closes its windows)"
  for n in "${others[@]}"; do
    echo "--${n//_/ } | bash=$WP param1=delete param2=$n terminal=false refresh=true"
  done
fi
