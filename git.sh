


# Git
alias gb="git branch"
alias gc='git commit -am '"${@}"''
alias gp="git push"
alias gl="git log"

gcb() {
    git branch | grep '\*' | awk '{print $2}'
}

git-config() {
    git config --global user.email "bhperry94@gmail.com"
    git config --global user.name "Ben Perry"
    git config --global core.editor "vim"
    git config --global push.autoSetupRemote true
    # Use SSH instead of HTTPS (e.g. for go install on private repo)
    git config --global url."git@github.com:".insteadOf "https://github.com/"
}

git-dir() {
    git rev-parse --show-toplevel
}

gnuke() {
    local DEL="-d"
    while [ "$1" ]; do
        case $1 in
            -d | -D )
                DEL=${1}
                ;;
            * )
                error "Unknown arg \"$1\""
                return 1
                ;;
        esac
        shift
    done
    gb | grep -v '\*' | xargs git branch ${DEL}
    git fetch --prune --all
}

gh-notifications-read() {
    # Useful for marking "ghost notifications" as read
    #   Can happen when spam messages send notifications but are deleted before you can resolve
    LAST_READ_AT=$1
    if [ ! "$LAST_READ_AT" ]; then
        echo "Missing arg LAST_READ_AT (format: YYYY-mm-DDTHH:MM:SSZ)"
        return 1
    fi
    gh api --method PUT -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28"  /notifications -f "last_read_at=$LAST_READ_AT" -F "read=true"
}