alias slt=st # sublime text
tw () { streamlink twitch.tv/$@ best --player mpv;} # twitch viewer
alias dtiso='node -e "console.log(new Date().toISOString())"' # print iso date
alias dt=dtiso
alias week='date +%V'
#alias vim=nvim
alias minify='node -e "console.log(JSON.stringify(JSON.parse(require(\"fs\").readFileSync(0,\"utf-8\"))));"'

pbjq() { pbpaste|jq; }

# ffprobe json output
ffprobej() { ffprobe -v quiet -print_format json -show_format -show_streams $@ |jq;} 

# adb screenshot to current date.png
adbscrot() { 
        FILENAME="adb_$(date +"%Y-%m-%d_%H-%M-%S").png"
        adb exec-out screencap -p > "$FILENAME"
        echo "$FILENAME"
}

# create or use python venv in current folder
venv() {
  local dir="${1:-.}"
  local venv_path="$dir/.venv"

  if [[ ! -d "$venv_path"  ]]; then
      echo "No venv found in $venv_path — creating..."
      python3 -m venv "$venv_path" || return 1
  fi

  echo "Activating $venv_path"
  source "$venv_path/bin/activate"
}

uuid() {
  uuidgen | tr -d '\n' | tr '[:upper:]' '[:lower:]'
}

isodate() {
  date -u +"%Y-%m-%dT%H.%M.%SZ"
}

cb() {
  # current branch
  git branch --show-current || git rev-parse --abbrev-ref HEAD
}

alias AEMU=$ANDROID_SDK_HOME/emulator/emulator

source <(fzf --zsh)
export ANSIBLE_HOST_KEY_CHECKING=False

# cd = zoxide
eval "$(zoxide init zsh --cmd cd)"
