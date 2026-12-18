

.PHONY : help
help:						## Prints a help msg
	@cat $(MAKEFILE_LIST) | grep -E '^[a-zA-Z_-]+:.*?## .*$$' | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
	@printf "$(BOLD)$(BRIGHT_GREEN)NO_COLOR=true: $(RESET)Tip: add this to your command when compiling to turn off coloring.\n"
