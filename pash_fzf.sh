#!/bin/bash

#TUI wrapper for https://github.com/dylanaraps/pash

export PASH_DIR="$HOME/.pash"
export PATH="$HOME/.local/bin:$PATH"

commands=("pash help"  \
		  "pash add"  \
		  "pash copy" \
		  "pash del"  \
		  "pash list" \
		  "pash show" \
		  "pash tree" \
		  "exit")

check_fzf () {
	if ! command -v "fzf" >/dev/null 2>&1 ; then
		if [ -f "$HOME/.fzf/bin/fzf" ]; then
			FZF="$HOME/.fzf/bin/fzf"
		fi
	fi
}

selectfzf () {
	CMD=$(printf "%s\n" "${commands[@]}" | "$FZF" --reverse --no-info --cycle)
}

check_fzf
selectfzf

while true; do
	case $CMD in
		"pash help")
			clear
			pash
			read
			selectfzf
			;;
			
		"pash add")
			clear
			echo "Введите имя:"
			read NAME
			eval "$CMD $NAME"
			read
			selectfzf
			;;
			
		"pash copy")
			clear
			CMD_2=$(pash list | "$FZF" --reverse --no-info --cycle)
			eval $CMD $CMD_2
			#selectfzf
			exit
			;;
			
		"pash del")
			clear
			CMD_2=$(pash list | "$FZF" --reverse --no-info --cycle)
			eval $CMD $CMD_2
			read
			selectfzf
			;;
			
		"pash list")
			clear
			eval $CMD
			read
			selectfzf
			;;
			
		"pash show")
			clear
			CMD_2=$(pash list | "$FZF" --reverse --no-info --cycle)

			printf "login: %*s\n" 6 "$CMD_2"
			printf "Password: %*s\n" 3 "$(eval $CMD $CMD_2)"
				#%*s позволяет задать ширину поля динамически. В данном случае, 15 — это ширина, которую вы можете настроить по своему усмотрению.
			
			read
			clear
			selectfzf
			;;
			
		"pash tree")
			clear
			eval $CMD
			read
			selectfzf
			;;
			
		"exit")
			clear
			eval $CMD
			;;
		*)
			echo "Неизвестная команда"
			exit
			;;
	esac
done
