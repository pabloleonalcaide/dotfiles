# CUSTOM ALIAS
alias mono="cd ~/dev/genially/mono-genially"
alias cli="cd ~/dev/genially/genially-cli"
alias mcp="cd ~/dev/genially/genially-admin-mcp"
alias home="cd ~"
alias sudo="sudo "
alias panel="genially-cli proxy -a panel"
alias listen="stripe listen --forward-to http://localhost:8001/payments/webhooks/stripe"
alias up='open "warp://launch/genially-dev"'
alias obsidian='cd "$HOME/Documents/Obsidian Vault"'
alias enable='genially-cli ff enable -f SALE_CAMPAIGN && genially-cli ff enable -f TEST_SALE_CAMPAIGN && genially-cli ff enable -f SALE_CAMPAIGN_UPGRADE'
alias disable='genially-cli ff disable -f SALE_CAMPAIGN && genially-cli ff disable -f TEST_SALE_CAMPAIGN && genially-cli ff disable -f SALE_CAMPAIGN_UPGRADE'

# GIT ALIAS
alias popo="git stash pop"
alias gst="git status"
alias gcm="git commit -m"
alias branch="git branch --show-current"
alias gpl="git pull --rebase --autostash"
alias branches="git branch"
alias remember='git log --since=yesterday.midnight --author="$(git config user.email)"'
alias yarni="yarn install --immutable --immutable-cache"
