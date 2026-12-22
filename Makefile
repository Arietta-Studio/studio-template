# Every make command of your studio comes from the studio engine (the `studio` command in the studio's
# image). `make help` lists them all.
STUDIO_MAKEFILE := $(shell command -v studio >/dev/null 2>&1 && studio makefile)

ifeq ($(strip $(STUDIO_MAKEFILE)),)
$(error The studio command is missing here. Run make on your studio's computer, or open this folder in its container (VS Code: Reopen in Container). README.md says more)
endif

include $(STUDIO_MAKEFILE)
