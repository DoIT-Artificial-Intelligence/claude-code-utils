#!/usr/bin/env bash
# Claude Code status line: model · dir · total session cost
input=$(cat)

model=$(printf '%s' "$input" | python3 -c 'import sys,json; print(json.load(sys.stdin).get("model",{}).get("display_name","Claude"))' 2>/dev/null)
dir=$(printf '%s' "$input" | python3 -c 'import sys,json,os; print(os.path.basename(json.load(sys.stdin).get("workspace",{}).get("current_dir","")))' 2>/dev/null)
cost=$(printf '%s' "$input" | python3 -c 'import sys,json; print("%.4f" % json.load(sys.stdin).get("cost",{}).get("total_cost_usd",0))' 2>/dev/null)

printf '%s · %s · Total cost: $%s' "$model" "$dir" "$cost"