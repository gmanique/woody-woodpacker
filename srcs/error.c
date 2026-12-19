
#include <stdlib.h>
#include <unistd.h>
#include "utilsLibc.h"
#include "error.h"

static const char *get_error_msg(int status) {
	static const char *messages[256] = {
		[NO_ERR]			= "All good\n",
		[MISSING_ARG_ERR]	= "Not enough arguments\n",
		[OPEN_ERR]			= "Open failed\n",
		[MALLOC_ERR]		= "Malloc failed\n",
		[LSEEK_ERR]			= "Lseek failed\n",
		[MMAP_ERR]			= "Mmap failed\n",
	};

	if (status < 0 || status >= 256 || !messages[status])
		return "Unknown error\n";
	return messages[status];
}

// Prints the error message if given, or a default one if status != 0, and exits of status
void	error(char *msg, int status) {
	if (status != 0) {
		write(2, "Error: ", 7);
		if (msg)
			write(2, msg, ft_strlen(msg));
		else {
			msg = (char *)get_error_msg(status);
			write(2, msg, ft_strlen(msg));
			write(2, "Fatal error\n", 12);
		}
	}
	else if (msg)
		write(1, msg, ft_strlen(msg));
	exit(status);
}
