
$(OBJ_DIR)/%.o : $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	@$(call log_info, Compilating $<..)
	@if ! OUTPUT=$$($(CC) $(CFLAGS) $(DEP_FLAGS) $(INCLUDES) -c $< -o $@ 2>&1); then \
		$(call log_err, Could not compile file : $<); \
		printf "%s\n" "$$OUTPUT"; \
		exit 1; \
	fi

$(OBJ_DIR)/%.o : $(SRC_DIR)/%.s
	@mkdir -p $(dir $@)
	@$(call log_info, Assembling $<..)
	@if ! OUTPUT=$$($(AS) $(ASFLAGS) $< -o $@ 2>&1); then \
		$(call log_err, Could not assemble file : $<); \
		printf "%s\n" "$$OUTPUT"; \
		exit 1; \
	fi

$(TARGET): $(OBJ)
	@mkdir -p $(BUILD_DIR)
	@$(call log_info, Linking $(NAME)..)
	@if ! OUTPUT=$$($(CC) $(CFLAGS) $(OBJ) $(DEP_FLAGS) $(INCLUDES) -o $(TARGET) 2>&1); then \
		$(call log_err, Could not link executable file : $(NAME)); \
		printf "%s\n" "$$OUTPUT"; \
		exit 1; \
	fi
	@$(call log_ok, Success !)
	
