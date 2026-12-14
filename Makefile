.PHONY: help setup lab run sync status save

help:  ## show commands
	@grep -E '^[a-z]+:.*##' $(MAKEFILE_LIST) | sed 's/:.*##/ -/'

setup:  ## install Python packages (run once, and after sync if packages changed)
	uv sync

lab:  ## open Jupyter Lab in the browser to run the notebooks
	uv run --with jupyterlab jupyter lab

run:  ## run a script: make run FILE=week1/scraper.py
	uv run python $(FILE)

sync:  ## get Ed's latest code into main and dev (and push to your GitHub)
	@git diff --quiet && git diff --cached --quiet || { echo "You have unsaved changes. Run 'make save' first."; exit 1; }
	git checkout main
	git pull upstream main
	git push origin main
	git checkout dev
	git merge main
	git push origin dev
	uv sync

status:  ## show branch and changed files
	@git branch --show-current
	@git status --short

save:  ## commit all changes on the current branch and push: make save MSG="what I did"
	git add -A
	git commit -m "$(or $(MSG),update)"
	git push -u origin HEAD
