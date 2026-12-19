NAME 			:= woody_woodpacker
AUTHORS			:= gmanique & amugisha
CC				:= cc
CFLAGS			:= -Wall -Wextra -Werror
AS				:= nasm
ASFLAGS			:= -f elf64
SRC_DIR			:= srcs
OBJ_DIR			:= objs
BUILD_DIR		:= bin
RM				:= rm -rf
INCLUDES		:= -Iincludes
DEP_FLAGS		:= -MMD -MP
SHELL			:= bash

BASE_SRC		:= error.c main.c read.c utilsLibc.c write.s
SRC				:= $(addprefix $(SRC_DIR)/, $(BASE_SRC))
OBJ				:= $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(filter %.c,$(SRC))) \
				   $(patsubst $(SRC_DIR)/%.s,$(OBJ_DIR)/%.o,$(filter %.s,$(SRC)))
DEPS			:= $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.d,$(filter %.c,$(SRC)))
TARGET			:= $(BUILD_DIR)/$(NAME)

.PHONY : all		## Compiles the project
all: check_src check_mode $(TARGET)

.PHONY : clean
clean:				## Deletes the obj directory
	@$(RM) $(OBJ_DIR)
	@$(call log_ok, Deleted objects !)

.PHONY : fclean
fclean:	clean		## Cleans everything
	@$(RM) $(BUILD_DIR)
	@$(call log_ok, Deleted executable !)

.PHONY : re			## Recompiles the project
re:	fclean all

-include mk/colors.mk
-include mk/sources.mk
-include mk/help.mk
-include mk/stats.mk
-include mk/build.mk
-include mk/debug.mk
-include $(DEPS)
