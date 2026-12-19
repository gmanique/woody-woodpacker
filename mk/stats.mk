.PHONY: stats
stats:				## Prints the repository stats
	@printf "\n$(BOLD)$(BRIGHT_CYAN)═══ Project Statistics ($(NAME)) ═══$(RESET)\n\n"
	@CODE_FILES=$$(find $(SRC_DIR) $(INC_DIRS) -type f \( -name "*.c" -o -name "*.h" -o -name "*.s" \) 2>/dev/null); \
	FILE_COUNT=$$(echo "$$CODE_FILES" | sed '/^$$/d' | wc -l); \
	RAW_LINES=$$(echo "$$CODE_FILES" | xargs -r cat 2>/dev/null | wc -l); \
	CLEAN_LINES=$$(echo "$$CODE_FILES" | xargs -r cat 2>/dev/null \
		| perl -0777 -pe 's/\/\*.*?\*\///gs; s/\/\/.*//g' \
		| sed '/^[[:space:]]*$$/d' | wc -l); \
	SIZE=$$(du -sh . --exclude=".git" --exclude="$(OBJ_DIR)" --exclude="$(BUILD_DIR)" 2>/dev/null | cut -f1); \
	printf "  $(BOLD)Files:$(RESET)          $(BRIGHT_YELLOW)%d$(RESET)\n" "$$FILE_COUNT"; \
	printf "  $(BOLD)Total lines:$(RESET)    $(BRIGHT_YELLOW)%d$(RESET) $(DIM)(raw)$(RESET)\n" "$$RAW_LINES"; \
	printf "  $(BOLD)Code lines:$(RESET)     $(BRIGHT_GREEN)%d$(RESET) $(DIM)(no comments/blanks)$(RESET)\n" "$$CLEAN_LINES"; \
	printf "  $(BOLD)Source size:$(RESET)    $(BRIGHT_CYAN)%s$(RESET)\n" "$$SIZE"

	@printf "\n$(BOLD)$(BRIGHT_BLUE)═══ Build System (Makefile & mk/*.mk) ═══$(RESET)\n\n"
	@MK_FILES=$$(find . -maxdepth 2 \( -name "Makefile" -o -path "./mk/*.mk" \) -type f 2>/dev/null); \
	MK_COUNT=$$(echo "$$MK_FILES" | sed '/^$$/d' | wc -l); \
	MK_RAW=$$(echo "$$MK_FILES" | xargs -r cat 2>/dev/null | wc -l); \
	MK_CLEAN=$$(echo "$$MK_FILES" | xargs -r cat 2>/dev/null \
		| sed 's/#.*//' \
		| sed '/^[[:space:]]*$$/d' | wc -l); \
	printf "  $(BOLD)Build files:$(RESET)    $(BRIGHT_YELLOW)%d$(RESET)\n" "$$MK_COUNT"; \
	printf "  $(BOLD)Total lines:$(RESET)    $(BRIGHT_YELLOW)%d$(RESET) $(DIM)(raw)$(RESET)\n" "$$MK_RAW"; \
	printf "  $(BOLD)Active lines:$(RESET)   $(BRIGHT_GREEN)%d$(RESET) $(DIM)(no comments/blanks)$(RESET)\n" "$$MK_CLEAN"

	@if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then \
		printf "\n$(BOLD)$(BRIGHT_MAGENTA)═══ Git Metrics ═══$(RESET)\n\n"; \
		COMMITS=$$(git rev-list --count HEAD 2>/dev/null || echo 0); \
		BRANCH=$$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "N/A"); \
		printf "  $(BOLD)Branch:$(RESET)         $(BRIGHT_CYAN)%s$(RESET)\n" "$$BRANCH"; \
		printf "  $(BOLD)Total commits:$(RESET)  $(BRIGHT_YELLOW)%s$(RESET)\n\n" "$$COMMITS"; \
		printf "  $(BOLD)$(UNDERLINE)Surviving lines per author (git blame):$(RESET)\n"; \
		git ls-files $(SRC_DIR) $(INC_DIRS) 2>/dev/null \
		| xargs -r -n1 git blame --line-porcelain 2>/dev/null \
		| sed -n 's/^author //p' \
		| sort | uniq -c | sort -rn \
		| awk -v grn="$(BRIGHT_GREEN)" -v cyn="$(BRIGHT_CYAN)" -v rst="$(RESET)" ' \
			{ count[NR]=$$1; $$1=""; sub(/^ /, ""); name[NR]=$$0; total+=count[NR] } \
			END { \
				for (i=1; i<=NR; i++) { \
					pct = (total > 0) ? (count[i] * 100 / total) : 0; \
					printf "    %s%-18s%s : %s%6d%s lines (%.1f%%)\n", cyn, name[i], rst, grn, count[i], rst, pct \
				} \
			}'; \
	fi
	@printf "\n"

