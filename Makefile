# Makefile for Guessing Game project
# Usage:
#   make                # builds README.md
#   make clean          # removes README.md
# Optional overrides:
#   make REPO_USER=username REPO_NAME=repo
#
# By default, REPO_USER and REPO_NAME are inferred from `git remote origin` if available.
REPO_USER ?= $(shell git config --get remote.origin.url | sed -E 's|.*github.com[:/]|/|; s|\.git$$||; s|^/([^/]+)/.*|\1|')
REPO_NAME ?= $(shell git config --get remote.origin.url | sed -E 's|.*github.com[:/][^/]+/([^/.]+)(\.git)?|\1|')

ifeq ($(strip $(REPO_USER)),)
  REPO_USER := your-username
endif
ifeq ($(strip $(REPO_NAME)),)
  REPO_NAME := guessinggame
endif

REPO_URL  := https://github.com/$(REPO_USER)/$(REPO_NAME)
PAGES_URL := https://$(REPO_USER).github.io/$(REPO_NAME)/

all: README.md

README.md: guessinggame.sh Makefile
	@echo "# Guessing Game Project" > README.md
	@echo >> README.md
	@echo "A tiny Bash game: guess how many **regular files** are in the current directory." >> README.md
	@echo >> README.md
	@echo "## Project URLs" >> README.md
	@echo "$(REPO_URL)" >> README.md
	@echo "$(PAGES_URL)" >> README.md
	@echo >> README.md
	@echo "## Date and Time of Make" >> README.md
	@date >> README.md
	@echo >> README.md
	@echo "## Number of lines of code in guessinggame.sh" >> README.md
	@wc -l < guessinggame.sh >> README.md

clean:
	@rm -f README.md
