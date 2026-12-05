#!/bin/bash

# Easier navigation: .., ..., ...., ....., ~ and -
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias -- -="cd -"

# Detect which `ls` flavor is in use
# Original version from Matthias Bynen's dotfiles doesn't work on my Mac.
# "ls --color > /dev/null 2>&1;" then returns true after brew install coreutils.
# See original version here: https://github.com/mathiasbynens/dotfiles/blob/master/.aliases#L18
if [[ "$(uname -s)" == "Darwin" ]]; then # Mac OS
	colorflag="-G"
	export LSCOLORS='BxBxhxDxfxhxhxhxhxcxcx'
else
  if ls --color > /dev/null 2>&1; then # GNU `ls`
  colorflag="--color"
	export LS_COLORS='no=00:fi=00:di=01;31:ln=01;36:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arj=01;31:*.taz=01;31:*.lzh=01;31:*.zip=01;31:*.z=01;31:*.Z=01;31:*.gz=01;31:*.bz2=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.jpg=01;35:*.jpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.avi=01;35:*.fli=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.ogg=01;35:*.mp3=01;35:*.wav=01;35:'
  fi
fi

# List all files colorized in long format
alias l="ls -lF ${colorflag}"

# List all files colorized in long format, excluding . and ..
alias la="ls -lAF ${colorflag}"

# List only directories
alias lsd="ls -lF ${colorflag} | grep --color=never '^d'"

# Always use color output for `ls`
alias ls="command ls ${colorflag}"

# Always enable colored `grep` output
# Note: `GREP_OPTIONS="--color=auto"` is deprecated, hence the alias usage.
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Enable aliases to be sudo’ed
alias sudo='sudo '

# Get week number
alias week='date +%V'

# Get macOS Software Updates, and update installed Ruby gems, Homebrew, npm, and their installed packages
alias update='sudo softwareupdate -i -a; brew update; brew upgrade; brew cleanup; npm install npm -g; npm update -g; sudo gem update --system; sudo gem update; sudo gem cleanup'

# IP addresses
alias ip="dig +short myip.opendns.com @resolver1.opendns.com"
alias localip="ipconfig getifaddr en0"
alias ips="ifconfig -a | grep -o 'inet6\? \(addr:\)\?\s\?\(\(\([0-9]\+\.\)\{3\}[0-9]\+\)\|[a-fA-F0-9:]\+\)' | awk '{ sub(/inet6? (addr:)? ?/, \"\"); print }'"

# Show active network interfaces
alias ifactive="ifconfig | pcregrep -M -o '^[^\t:]+:([^\n]|\n\t)*status: active'"

# Canonical hex dump; some systems have this symlinked
command -v hd > /dev/null || alias hd="hexdump -C"

# Intuitive map function
# For example, to list all directories that contain a certain file:
# find . -name .gitattributes | map dirname
alias map="xargs -n1"

# One of @janmoesen’s ProTip™s
for method in GET HEAD POST PUT DELETE TRACE OPTIONS; do
	alias "${method}"="lwp-request -m '${method}'"
done

# Kill all the tabs in Chrome to free up memory
# [C] explained: http://www.commandlinefu.com/commands/view/402/exclude-grep-from-your-grepped-output-of-ps-alias-included-in-description
alias chromekill="ps ux | grep '[C]hrome Helper --type=renderer' | grep -v extension-process | tr -s ' ' | cut -d ' ' -f2 | xargs kill"

# Reload the shell (i.e. invoke as a login shell)
alias reload="exec ${SHELL} -l"

# Print each PATH entry on a separate line
alias path='echo -e ${PATH//:/\\n}'

##################
# CUSTOM ALIASES
##################
# Source .zshrc, which updates all other commands
alias s="source ~/.zshrc"

# npm run aliases
alias run="npm run"
alias rd="npm run dev"
alias rs="npm run server"
alias rw="npm run watch"
alias rb="npm run build"
alias rbw="npm run build:watch"
alias rt="npm run test"
alias rtw="npm run test:watch"
alias rp="npm run preview"

# Aliases for globally installed npm modules
alias t=trash
alias ncu="npm-check -u"
alias svgop="svgo --pretty --disable=mergePaths,convertShapeToPath --multipass"
alias svgor="svgop --recursive"

# Aliases for np
alias pub="np"
alias patch="np patch"
alias minor="np minor"
alias major="np major"

# Gulp aliases
alias gulp='npx gulp'
alias ncud='npx npm-check-updates --deep -i'

# Clean Node Modules. 
# Deletes away all node_modules and package-lock.json files. Useful for cleaning up monorepos.
alias cnm='find . -type d -name "node_modules" -exec rm -rf {} + && find . -type f -name "package-lock.json" -delete'

# Changesets aliases
alias changesets="npx @changesets/cli $@"

# Claude capped at 100 columns (narrower windows still wrap at the edge). `command claude` skips it.
alias claude='maxcols claude'

# Claude with headroom context compression
hclaude() { headroom wrap claude "$@"; }
claudeh() { headroom wrap claude "$@"; }
hcodex() { headroom wrap codex "$@"; }
codexh() { headroom wrap codex "$@"; }