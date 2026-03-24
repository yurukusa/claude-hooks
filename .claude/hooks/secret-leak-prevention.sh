COMMAND=$(cat | jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$COMMAND" ] && exit 0
if echo "$COMMAND" | grep -qE '\bgit\s+add\s+.*\.(env|pem|key)\b'; then
    echo "BLOCKED: Adding secret file to git" >&2; exit 2
fi
if echo "$COMMAND" | grep -qE '\bgit\s+add\s+.*(id_rsa|id_ed25519|credentials)\b'; then
    echo "BLOCKED: Adding credential to git" >&2; exit 2
fi
if echo "$COMMAND" | grep -qE '\bgit\s+add\s+(-A|--all|\.)\s*$'; then
    [ -f ".env" ] || [ -f ".env.local" ] && { echo "BLOCKED: git add all with .env present" >&2; exit 2; }
fi
exit 0
