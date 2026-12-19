#ifndef WOODY_READ_H
# define WOODY_READ_H

#include <stddef.h>


typedef struct s_file {
	size_t	len;
	char 	*content;	// READ ONLY OR BUS ERROR
}	t_file;


void	free_file(t_file *file);
t_file	*read_file(char *filename);

#endif

