command -v claude &>/dev/null || return 0

claude.home() {
	# Claude Code against the home LLM router (wrynegade/home application/lite-llm)
	#
	#   default / haiku / sonnet slots -> "yagehome" model group (GPU host, CPU fallback)
	#   '/model opus'                  -> real Claude, billed to API credits
	#
	# plain `claude` is untouched and keeps using the subscription
	local router_url="${CLAUDE_HOME__ROUTER_URL:-http://192.168.69.100:11434}"
	local router_key_ref='op://27lf2zsq4fwwgw4sqlte4tynhm/claude/home-llm-router-key'  # yage/home

	local router_key
	router_key="$(op read "${router_key_ref}")" && [[ "${router_key}" ]] \
		|| { echo "claude.home : unable to read router key from 1Password (${router_key_ref})" >&2; return 1; }

	ANTHROPIC_BASE_URL="${router_url}" \
	ANTHROPIC_AUTH_TOKEN="${router_key}" \
	ANTHROPIC_MODEL=yagehome \
	ANTHROPIC_DEFAULT_HAIKU_MODEL=yagehome \
	ANTHROPIC_DEFAULT_SONNET_MODEL=yagehome \
	ANTHROPIC_DEFAULT_OPUS_MODEL=claude-opus-5-5 \
		claude "${@}"
}
