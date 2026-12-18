set -o vi

# History
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth
shopt -s histappend

# Terminal
shopt -s checkwinsize

parse_git_branch() {
    local branch
    branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null) || return
    printf ' (%s)' "$branch"
}
PS1='[\[\e[32m\]\u@\h\[\e[0m\]] \[\e[1;34m\]\w\[\e[0m\]\[\e[33m\]$(parse_git_branch)\[\e[0m\]\n\$ '

alias v="nvim"
export EDITOR=nvim
export VISUAL=nvim

# Notes
NOTES_DIR="$HOME/Documents/notes"

note() {
    local file="$NOTES_DIR/${1:?Usage: note <filename>}"
    mkdir -p -- "$(dirname -- "$file")" || return
    nvim -- "$file"
}

_note_complete() {
    local prefix=${COMP_WORDS[COMP_CWORD]}
    local path

    COMPREPLY=()
    while IFS= read -r path; do
        [[ -d $path ]] && path+=/
        COMPREPLY+=("${path#"$NOTES_DIR/"}")
    done < <(compgen -f -- "$NOTES_DIR/$prefix")
}

complete -o filenames -o nospace -F _note_complete note
