#ifndef WOODY_ERROR_H
# define WOODY_ERROR_H

enum {
	NO_ERR,
	MISSING_ARG_ERR,
	OPEN_ERR,
	MALLOC_ERR,
	LSEEK_ERR,
	MMAP_ERR
};

void	error(char *msg, int status);

#endif
