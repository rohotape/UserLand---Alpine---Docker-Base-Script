
# Persistent shell history across sessions
shopt -s histappend
export PROMPT_COMMAND="history -a; history -n"
