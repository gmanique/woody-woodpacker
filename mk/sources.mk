IGNORE_TAG := // Do not compile

GET_VALID_SRCS = find $(SRC_DIR) -type f \( -name "*.c" -o -name "*.s" \) ! -name "test_*" \
	-exec grep -L -i "$(IGNORE_TAG)" {} + 2>/dev/null | sed 's|^$(SRC_DIR)/||' | sort

.PHONY: check_src
check_src:			## Checks for differences in sources
	@ACTUAL=$$($(GET_VALID_SRCS)); \
	DECLARED=$$(echo "$(BASE_SRC)" | tr ' ' '\n' | sed '/^$$/d' | sort); \
	MISSING=$$(comm -23 <(echo "$$ACTUAL") <(echo "$$DECLARED") | tr '\n' ' '); \
	EXTRA=$$(comm -13 <(echo "$$ACTUAL") <(echo "$$DECLARED") | tr '\n' ' '); \
	if [ -n "$$MISSING" ] || [ -n "$$EXTRA" ]; then \
		$(call log_warn, BASE_SRC is desynchronized with $(SRC_DIR)/); \
		[ -n "$$MISSING" ] && printf "  $(BRIGHT_GREEN)+ Untracked:$(RESET) %s\n" "$$MISSING"; \
		[ -n "$$EXTRA" ]   && printf "  $(BRIGHT_RED)- Missing:  $(RESET) %s\n" "$$EXTRA"; \
		printf "  $(DIM)Tip: run 'make update' to fix automatically$(RESET)\n"; \
	else \
		$(call log_info, BASE_SRC is synchronized with $(SRC_DIR)/); \
	fi

.PHONY: update
update:				## Updates differences in sources
	@$(call log_info, Scanning $(SRC_DIR)/ for source files...)
	@FILES=$$($(GET_VALID_SRCS) | tr '\n' ' ' | sed 's/ $$//'); \
	awk -v files="$$FILES" ' \
		/^BASE_SRC[[:space:]]*:=/ { print "BASE_SRC\t\t:= " files; next } \
		{ print } \
	' Makefile > Makefile.tmp && mv Makefile.tmp Makefile
	@$(call log_ok, Updated BASE_SRC!)


