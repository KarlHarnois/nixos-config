def bar($ratio):
  ($ratio * 10 | floor) as $filled
  | ("█" * $filled) + ("░" * (10 - $filled));

def finished: .status == "merged" or .status == "accepted";

def tally($children):
  [$children[] | select(.status != "dropped")] as $live
  | {done: [$live[] | select(finished)] | length,
     total: $live | length,
     all_dropped: (($live | length) == 0 and ($children | length) > 0)};

def ratio:
  if .total > 0 then .done / .total
  elif .all_dropped then 1
  else 0
  end;

def row($epic; $tally):
  ($tally | ratio) as $ratio
  | {ratio: $ratio, id: $epic.id, title: $epic.title,
     progress: "\(bar($ratio)) \($ratio * 100 | floor)%",
     done: "\($tally.done)/\($tally.total)"};

.items as $all
| [$all[]
   | select(.kind == "epic")
   | . as $epic
   | row($epic; tally([$all[] | select(.parent_id == $epic.id)]))]
| sort_by(-.ratio)
| map(del(.ratio))
