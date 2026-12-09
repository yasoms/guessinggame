.PHONY: all README.md 
all: README.md
README.md: guessinggame.sh makefile
	echo "# guessing game" > README.md
	echo "" >> README.md
	echo "**date and time** $$(date)" >> README.md
	echo >> README.md
	echo "**number of lines of code in guessinggame.sh** $$(wc -l < guessinggame.sh)" >> README.md
