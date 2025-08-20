
# set -o vi # bash vi mode at command line
bindkey -v # zsh vi mode at command line


export PATH=${PATH}:~/Library/Python/3.11/bin:~/bin/:~/.local/bin

# PYTHON_VERSION=3.9
# export PATH=${PATH}:~/bin:~/Library/Python/${PYTHON_VERSION}/bin
PYTHON_VERSION=3.11
# PYTHON_PATH=/Library/Frameworks/Python.framework/Versions/${PYTHON_VERSION}/bin/
# 3.11 mapped to /usr/local/bin/python3.11
# export PATH=${PATH}:${PYTHON_PATH}

PYTHON_EX="python${PYTHON_VERSION}"

# Python installer needs Install Certificates.command to run,
# but it wants to modify files that I do not haver permission to modify,
# so set the env variables to where these files are rather than
# trying to set symlinks.
# Moreover this may need to be run in the virtualenv
CERT_PATH=$(${PYTHON_EX} -m certifi)
export SSL_CERT_FILE=${CERT_PATH}
export REQUESTS_CA_BUNDLE=${CERT_PATH}

export VISUAL=nvim

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Cut-and-paste of someone's prompt formatting from
#   https://stackoverflow.com/questions/1128496/to-get-a-prompt-which-indicates-git-branch-in-zsh
# with a link to useful examples:
#   https://github.com/zsh-users/zsh/blob/master/Misc/vcs_info-examples
setopt prompt_subst
autoload -Uz vcs_info
zstyle ':vcs_info:*' stagedstr 'M' 
zstyle ':vcs_info:*' unstagedstr 'M' 
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' actionformats '%F{5}[%F{2}%b%F{3}|%F{1}%a%F{5}]%f '
zstyle ':vcs_info:*' formats \
  '%F{5}[%F{2}%b%F{5}] %F{2}%c%F{3}%u%f'
zstyle ':vcs_info:git*+set-message:*' hooks git-untracked
zstyle ':vcs_info:*' enable git 
+vi-git-untracked() {
  if [[ $(git rev-parse --is-inside-work-tree 2> /dev/null) == 'true' ]] && \
  [[ $(git ls-files --other --directory --exclude-standard | sed q | wc -l | tr -d ' ') == 1 ]] ; then
  hook_com[unstaged]+='%F{1}??%f'
fi
}


precmd () { vcs_info }
PROMPT='%F{5}[%F{2}%n%F{5}] %F{3}%3~ ${vcs_info_msg_0_} %f%# '
