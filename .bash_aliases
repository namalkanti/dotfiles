#Config Aliases
alias aliases='gvim ~/.bash_aliases'
alias ssh-config='gvim ~/.ssh/config'

# enable color support of ls and also add handy aliases
alias ls='ls -h --color=auto'
alias kat='cat'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

#Vim aliases
alias vim='nvim'
alias gvim='neovide'

#Usability aliases
alias ll='ls -alF'
alias la='ls -A'
alias du='du -kh'
alias df='df -kTh'

alias status='sudo systemctl status'
alias is-active='sudo systemctl is-active'
alias start='sudo systemctl start'
alias stop='sudo systemctl stop'
alias restart='sudo systemctl restart'
alias daemon-reload='sudo systemctl daemon-reload'
alias sysedit='sudo -E systemctl edit'

#Python Aliases
alias pip='uv pip'

activate() {
    local target="${1:-.}"
    local names=(".venv" "venv")

    if [ -n "$1" ]; then
        for name in "${names[@]}"; do
            if [ -f "$target/$name/bin/activate" ]; then
                source "$target/$name/bin/activate"
                return 0
            fi
        done
        echo "No virtualenv found in $target (${names[*]})" >&2
        return 1
    fi

    local dir="$PWD"
    while [ "$dir" != "/" ]; do
        for name in "${names[@]}"; do
            if [ -f "$dir/$name/bin/activate" ]; then
                source "$dir/$name/bin/activate"
                return 0
            fi
        done
        dir="$(dirname "$dir")"
    done

    echo "No virtualenv (.venv/venv) found in current or parent directories" >&2
    return 1
}


#Arch Aliases
alias offline='sudo shutdown now'
alias reboot='sudo shutdown --reboot now'

#Tmux aliases
alias tn='tmux -2 new -s'
alias tl='tmux ls'
alias ta='tmux a -t'


#lf commands
lf () {
    export LF_CD_FILE="/tmp/lf-cd-$$"
    rm -f "$LF_CD_FILE"
    command lf "$@"
    if [ -f "$LF_CD_FILE" ]; then
        local target="$(cat "$LF_CD_FILE")"
        rm -f "$LF_CD_FILE"
        [ -d "$target" ] && cd "$target"
    fi
    unset LF_CD_FILE
}

#Aider aliases
alias aider='aider --cache-prompts --no-auto-commits --reasoning-effort low --model openrouter/deepseek/deepseek-v4.1-flash --weak-model openrouter/deepseek/deepseek-v4.1-flash'
alias aider-deepseek='aider --cache-prompts --no-auto-commits --reasoning-effort low --model openrouter/deepseek/deepseek-v4-pro-0813 --weak-model openrouter/deepseek/deepseek-v4.1-flash'
alias aider-gemini='aider --cache-prompts --no-auto-commits --subtree-only --model gemini/gemini-3.8-flash --weak-model gemini/gemini-3.8-flash'
alias aider-sol='aider --cache-prompts --no-auto-commits --reasoning-effort none --model openai/gpt-6.1-sol --weak-model openai/gpt-6-luna'
alias aider-astra='aider --cache-prompts --no-auto-commits --reasoning-effort none --model openai/gpt-6-astra --weak-model openai/gpt-6-luna'
alias aider-opus='aider --cache-prompts --no-auto-commits --thinking-tokens 0 --model anthropic/claude-opus-5-5 --weak-model anthropic/claude-haiku-5-5'
alias aider-sonnet='aider --cache-prompts --no-auto-commits --thinking-tokens 0 --model anthropic/claude-sonnet-5-5 --weak-model anthropic/claude-haiku-5-5'
alias aider-fable='aider --cache-prompts --no-auto-commits --thinking-tokens 0 --model anthropic/claude-fable-5-1 --weak-model anthropic/claude-haiku-5-5'
alias aider-qwen='aider --cache-prompts --no-auto-commits --model openrouter/qwen/qwen3.8-27b --weak-model openrouter/qwen/qwen3.8-27b'
export AIDER_READ=~/.aider.instructions.md

#Pi aliases
ask() {
    PI_REASONING_LEVEL=off pi -p --no-session --no-tools \
        --system-prompt 'Be concise and direct. Use minimal markdown. End with a single bold summary line starting with "**TL;DR:**".' \
        --model openrouter/deepseek/deepseek-v4.1-flash \
        "$@"
}

cmd() {
    local result
    result=$(PI_REASONING_LEVEL=off pi -p --no-session --no-tools \
        --system-prompt 'Output only a single shell command with no explanation, markdown, or extra text. The command must be directly executable in bash.' \
        --model openrouter/deepseek/deepseek-v4.1-flash \
        "$@")
    printf '%s\n' "$result"
    printf '%s' "$result" | xclip -selection clipboard
}

#Reverse SSH copy (via RemoteForward 2222 localhost:22)
#Prefix the originating machine path with ":" (e.g. `rscp file.txt :~/Downloads/` or `rscp :~/file.txt .`)
rscp() {
    local port=2222
    local scp_args=()
    local had_target=0

    for arg in "$@"; do
        case "$arg" in
            :*)
                had_target=1
                scp_args+=("localhost:${arg#:}")
                ;;
            *)
                scp_args+=("$arg")
                ;;
        esac
    done

    if [ "$had_target" -eq 0 ]; then
        echo "rscp: missing local machine target prefixed with ':' (e.g. \":path/to/target\")" >&2
        return 1
    fi

    scp -P "$port" "${scp_args[@]}"
}

