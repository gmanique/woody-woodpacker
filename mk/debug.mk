
MODE			?= release
MODE_FILE		:= $(OBJ_DIR)/.mode

ifeq ($(MODE), debug)
	CFLAGS		+= -g3 -DDEBUG_MODE
	ASFLAGS		+= -g -F dwarf
else
	CFLAGS		+= -DNDEBUG
endif

.PHONY: check_mode
check_mode:			## Checks whether last compilation was in the same mode
	@mkdir -p $(OBJ_DIR)
	@PREV=$$(cat $(MODE_FILE) 2>/dev/null || echo ""); \
	if [ -n "$$PREV" ] && [ "$$PREV" != "$(MODE)" ]; then \
		$(call log_warn,Mode switched ($$PREV -> $(MODE)), cleaning objects...); \
		find $(OBJ_DIR) -type f \( -name "*.o" -o -name "*.d" \) -delete; \
		$(RM) $(TARGET); \
	fi
	@echo "$(MODE)" > $(MODE_FILE)

.PHONY: debug
debug:				## Compiles in debug mode
	@$(MAKE) --no-print-directory MODE=debug all

