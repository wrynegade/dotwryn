command -v claude &>/dev/null || return 0

claude.home() {
	# Claude Code against the lite-llm router (wrynegade/home application/lite-llm)
	#
	# every model slot -> "yagehome" model group (yagehome-llm GPU hosts)
	# CLAUDE_CODE_MAX_CONTEXT_TOKENS matches hostDefaults.maxInputTokens in application/lite-llm
	#
	# plain `claude` is untouched and keeps using the subscription
	local router_url="${CLAUDE_HOME__ROUTER_URL:-http://192.168.69.100:11434}"
	local router_key_ref='op://27lf2zsq4fwwgw4sqlte4tynhm/yagehome-llm/lite-llm/master-key'  # yage/home

	local router_key
	router_key="$(op read "${router_key_ref}")" && [[ "${router_key}" ]] \
		|| { echo "claude.home : unable to read lite-llm master key from 1Password (${router_key_ref})" >&2; return 1; }

	ANTHROPIC_BASE_URL="${router_url}" \
	ANTHROPIC_AUTH_TOKEN="${router_key}" \
	ANTHROPIC_MODEL=yagehome \
	ANTHROPIC_DEFAULT_HAIKU_MODEL=yagehome \
	ANTHROPIC_DEFAULT_SONNET_MODEL=yagehome \
	ANTHROPIC_DEFAULT_OPUS_MODEL=yagehome \
	CLAUDE_CODE_MAX_CONTEXT_TOKENS=131072 \
		claude "${@}"
}
