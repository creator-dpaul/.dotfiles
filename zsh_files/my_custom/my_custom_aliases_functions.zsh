#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
# Author: Debashis Paul																													 #
# Descriptions: This file contains all my custome Shell configurations which is used by 'zsh' Shell. 									 #
#               This file is consumed by .oh-my-zsh which is the framework for managing zsh configurations								 #
#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
# Change log																															 #
# <dd-mmm-yyyy: Reason>																													 #
# 16-Aug-2025: Created this file based on the .dotfiles I used to use earlier. The link is given below:									 #
#              https://github.com/send2deb/dotfiles/blob/master/bash_files/.bash_zsh_common												 #
#																																		 #
# dd-mmm-yyyy: <change log> 					 																						 #
# dd-mmm-yyyy: <change log>    		 																						 #
#              																															 #
#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
# Sections:																																 #
# 1. Basic Common Customization																											 #
# 2. Useful Functions 																													 #
#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#

#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
# 1. Basic Common Customization																											 #
#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
#Prevent overwriting files
set -o noclobber

#Shortcut for PWD
alias p="pwd"

#Use "lsl" for "ls -l"
alias lsl="ls -l"

# Preferred 'ls' implementation
alias ll='ls -FGlAhp'

#Use "lla" for "ll -a" (ll is an alias)
alias lla="ll -a"

#Use "cl" for "curl -L"
alias cl="curl -L"

#Use "now" for 'date + "%T"'
alias now='date + "%T"'

#Always do interactive remove
alias rm='rm -i'

#Show last few commands using shortcut
alias h='history | tail'

#Shortcut for read-write-execute (owner) - read-execute (group) - read-execute (all)
alias ch='chmod 755'

# Preferred 'cp' implementation
alias cp='cp -iv' 

# Preferred 'mv' implementation
alias mv='mv -iv' 

#Preferred 'CD' options
alias cd..='cd ../'                         # Go back 1 directory level (for fast typers)
alias ..='cd ../'                           # Go back 1 directory level
alias ...='cd ../../'                       # Go back 2 directory levels
alias .3='cd ../../../'                     # Go back 3 directory levels
alias .4='cd ../../../../'                  # Go back 4 directory levels
alias .5='cd ../../../../../'               # Go back 5 directory levels
alias .6='cd ../../../../../../'            # Go back 6 directory levels

#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
# 5. Useful Functions																						 							 #
#- - - - - - -  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -#
#Function can take arguments
# Create a new directory and then do cd to go isnide that directory
# Credit https://medium.com/@webprolific/getting-started-with-dotfiles-43c3602fd789
function mkd() {
  mkdir -p "$@" && cd "$@"
}

# Open man page as PDF
# Credit https://medium.com/@webprolific/getting-started-with-dotfiles-43c3602fd789
function manpdf() {
 man -t "${1}" | open -f -a /Applications/Preview.app/
}

# Determine size of a file or total size of a directory
# Credit https://github.com/mathiasbynens/dotfiles/blob/master/.functions
function fs() {
	if du -b /dev/null > /dev/null 2>&1; then
		local arg=-sbh;
	else
		local arg=-sh;
	fi
	if [[ -n "$@" ]]; then
		du $arg -- "$@";
	else
		du $arg .[^.]* ./*;
	fi;
}

# Compare original and gzipped file size
# Credit https://github.com/mathiasbynens/dotfiles/blob/master/.functions
function gz() {
	local origsize=$(wc -c < "$1");
	local gzipsize=$(gzip -c "$1" | wc -c);
	local ratio=$(echo "$gzipsize * 100 / $origsize" | bc -l);
	printf "orig: %d bytes\n" "$origsize";
	printf "gzip: %d bytes (%2.2f%%)\n" "$gzipsize" "$ratio";
}

# `o` with no arguments opens the current directory, otherwise opens the given location
# Credit https://github.com/mathiasbynens/dotfiles/blob/master/.functions
function o() {
	if [ $# -eq 0 ]; then
		open .;
	else
		open "$@";
	fi;
}
#- - - - - - -  - - - - - - - - - - - - - - - - - -   End of File   - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -- - - - #