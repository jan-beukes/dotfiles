# ~/.bash_profile

export XCURSOR_SIZE=24
# Start the ssh agent if it is not aleady
if [ -z "$SSH_AUTH_SOCK" ] ; then
  eval $(ssh-agent -s)
fi

[[ -f ~/.bashrc ]] && . ~/.bashrc
