# Title and closing "slides" for the talk.
#   source ./slides.sh
#   wat   # title
#   thx   # closing
#   crepl # C REPL
#   jsc   # JS REPL
# Works in bash and zsh.

_slide_center() {
  # center one line horizontally; $1 = text, $2 = visible width (optional)
  local text=$1 width=${2:-${#1}}
  local cols=$(tput cols)
  local pad=$(((cols - width) / 2))
  ((pad < 0)) && pad=0
  printf '%*s%s\n' "$pad" '' "$text"
}

_slide_vpad() {
  # push content down so $1 lines end up vertically centered
  local rows=$(tput lines)
  local pad=$(((rows - $1) / 2))
  local i
  for ((i = 0; i < pad; i++)); do echo; done
}

_slide_type() {
  # typewriter effect
  local s=$1 i
  for ((i = 0; i < ${#s}; i++)); do
    printf '%s' "${s:$i:1}"
    sleep 0.04
  done
  echo
}

wat() {
  local url='https://www.destroyallsoftware.com/talks/wat'
  local b=$'\e[1;35m' d=$'\e[2m' r=$'\e[0m'
  clear
  _slide_vpad 9
  _slide_center "${b}██     ██  █████  ████████${r}" 26
  _slide_center "${b}██     ██ ██   ██    ██   ${r}" 26
  _slide_center "${b}██  █  ██ ███████    ██   ${r}" 26
  _slide_center "${b}██ ███ ██ ██   ██    ██   ${r}" 26
  _slide_center "${b} ███ ███  ██   ██    ██   ${r}" 26
  echo
  echo
  _slide_center "${d}with apologies to Gary Bernhardt${r}" 32
  # OSC 8 makes the URL clickable in terminals that support it
  _slide_center $'\e]8;;'"$url"$'\e\\'"$url"$'\e]8;;\e\\' ${#url}
  _slide_vpad 9
}

thx() {
  local b=$'\e[1;35m' p=$'\e[1;32m' o=$'\e[33m' r=$'\e[0m'
  # left edge of the 50-col banner, so the REPL lines line up under it
  local indent=$((($(tput cols) - 50) / 2))
  ((indent < 0)) && indent=0
  local sp=$(printf '%*s' "$indent" '')
  clear
  _slide_vpad 11
  _slide_center "${b}████████ ██   ██  █████  ███    ██ ██   ██ ███████${r}" 50
  _slide_center "${b}   ██    ██   ██ ██   ██ ████   ██ ██  ██  ██     ${r}" 50
  _slide_center "${b}   ██    ███████ ███████ ██ ██  ██ █████   ███████${r}" 50
  _slide_center "${b}   ██    ██   ██ ██   ██ ██  ██ ██ ██  ██       ██${r}" 50
  _slide_center "${b}   ██    ██   ██ ██   ██ ██   ████ ██   ██ ███████${r}" 50
  echo
  echo
  sleep 0.5
  printf '%s%s> %s' "$sp" "$p" "$r"
  _slide_type 'typeof applause'
  sleep 0.6
  echo "${sp}${o}'undefined'${r}"
  _slide_vpad 11
}

# C REPL with stdio.h preloaded and warnings off, so printf works with no setup.
unalias crepl 2>/dev/null # an old alias would break the definition below in zsh
crepl() {
  clang-repl -Xcc -w -Xcc -include -Xcc stdio.h "$@"
}

# Node REPL without the grey preview of each result. A REPL started this way
# skips the history file, so hook up the one plain node uses.
jsc() {
  node -e "require('repl').start({ preview: false }).setupHistory(require('os').homedir() + '/.node_repl_history', () => {})"
}
