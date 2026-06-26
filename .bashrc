
umask 022

export LC_ALL=C.UTF-8
export LANG=C.UTF-8
export LANGUAGE=C.UTF-8
export TZ='Asia/Shanghai'
export TIME_STYLE='+%Y-%m-%d %H:%M:%S'

export NVM_NODEJS_ORG_MIRROR="https://npmmirror.com/mirrors/node/"
export PIP_INDEX_URL="https://mirrors.aliyun.com/pypi/simple/"
export RUSTUP_DIST_SERVER="https://mirrors.aliyun.com/rustup/"
export RUSTUP_UPDATE_ROOT="https://mirrors.aliyun.com/rustup/rustup/"

export ANTHROPIC_API_KEY=""
export ANTHROPIC_BASE_URL=""
export ANTHROPIC_MODEL=""
export ANTHROPIC_DEFAULT_HAIKU_MODEL="$ANTHROPIC_MODEL"
export ANTHROPIC_DEFAULT_SONNET_MODEL="$ANTHROPIC_MODEL"
export ANTHROPIC_DEFAULT_OPUS_MODEL="$ANTHROPIC_MODEL"
export CLAUDE_CODE_SUBAGENT_MODEL="$ANTHROPIC_MODEL"
export CLAUDE_CODE_ATTRIBUTION_HEADER="0"
export CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS="1"
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC="1"

# If not running interactively, return
[ -z "$PS1" ] && return

# don't put duplicate lines in the history. See bash(1) for more options
# ... or force ignoredups and ignorespace
HISTCONTROL=ignoredups:ignorespace

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

function bash_set_proxy() {
    local PROXY_SERVER='http://127.0.0.1:20808'
    export HTTP_PROXY=$PROXY_SERVER
    export HTTPS_PROXY=$HTTP_PROXY
    export NO_PROXY='localhost,127.0.0.1'
    export http_proxy=$HTTP_PROXY
    export https_proxy=$HTTPS_PROXY
    export no_proxy=$NO_PROXY
}

function bash_unset_proxy() {
    unset HTTP_PROXY HTTPS_PROXY NO_PROXY http_proxy https_proxy no_proxy
}

function source_if_exist() {
    local fpath="$1"
    if [ -f $fpath ]; then
        source $fpath
    fi
}

function cd() {
    builtin cd "$@"
}

function add_path() {
    local env_var="$1"
    local new_path="$2"

    if [[ -n "$new_path" && "${!env_var}" != *"$new_path*" ]]; then
        export $env_var="$new_path:${!env_var}"
    fi
}

# Alias config
alias rsrc='source ~/.bashrc'
alias ls='ls --color=auto'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# Prompt config
source_if_exist git-prompt.sh

function color() {
    local code="$1"
    printf '\[\e[%sm\]' "$code"
}

export PROMPT_COMMAND='echo'
export PS1="$(color 32)\u$(color 0)@$(color 94)\h $(color 33)\w$(color 92)\$(__git_ps1)$(color 0)\n\$ "

bind "set show-all-if-ambiguous on"

# Disable cursor blinking
echo -e "\e[?12l"
