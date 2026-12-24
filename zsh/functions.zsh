# FUNCTIONS

# list branch and checkout to the selected one
function gch() {
 git checkout $(git branch -a | fzf)
}


# list branchs and remove the selected one
function rmv() {
 git branch -D $(git branch -a | fzf)
}

# build all applications in genially
function cayena() {
 yarn && yarn b:deps
}

function tags() {
  echo  "[addlogs, assets, bad, build, changes, chore, ci, config, docs, downgrade, experimental, feat, fix, format, hotfix, initial, langs, perf, removelogs, responsive, remove, refactor, rename, revert, style, test, summary, security, seo, scout, texts, merge, upgrade, ux, warnings, wip]"
}

# Reinstall Genially skills via skills add (clone path uses gh auth).
# Workaround for npx skills update bug with private repos.
function upskills() {
  local lock="$HOME/.agents/.skill-lock.json"
  [[ -f "$lock" ]] || { echo "No skill lock at $lock" >&2; return 1 }
  local skills=("${(@f)$(jq -r '.skills | to_entries[] | select(.value.source == "Genially/genially-skills") | .key' "$lock")}")
  (( ${#skills[@]} )) || { echo "No Genially skills found in $lock" >&2; return 1 }
  echo "Reinstalling ${#skills[@]} Genially skill(s): ${skills[*]}"
  for s in "${skills[@]}"; do
    echo "=== $s ==="
    npx -y skills add Genially/genially-skills --global --skill "$s" --agent claude-code --yes || return $?
  done
}

# AWS SSO: pinta credenciales temporales para local/staging
aws-creds() {
  local profile="${1:-backend}"
  if ! aws sts get-caller-identity --profile "$profile" >/dev/null 2>&1; then
    echo "Sesión SSO caducada para '$profile'. Login..." >&2
    aws sso login --profile "$profile"
  fi
  echo "# AWS creds para '$profile' — caducan en unas horas" >&2
  aws configure export-credentials --profile "$profile" --format env
}
