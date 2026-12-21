# Point interactive ash shells to ~/.ashrc
export ENV="$HOME/.ashrc"
. "$ENV"

# Run your post-login Docker startup script
[ -x ~/startup.sh ] && ~/startup.sh
