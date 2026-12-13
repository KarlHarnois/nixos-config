profile="$1"
keyword="$2"
places="$HOME/$FIREFOX_PROFILES_PATH/$profile/places.sqlite"

url="$(sqlite3 "file:$places?immutable=1" \
  "SELECT url FROM moz_places JOIN moz_keywords ON moz_keywords.place_id = moz_places.id WHERE keyword = '$keyword'")"

if [[ -z "$url" ]]; then
  notify-send "No Firefox bookmark with keyword '$keyword' in profile '$profile'"
  exit 1
fi

firefox -P "$profile" "$url"
