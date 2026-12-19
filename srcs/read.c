
#include "read.h"
#include "error.h"
#include <fcntl.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/mman.h>

void	free_file(t_file *file) {
	if (!file)
		return ;
	if (file->content)
		munmap(file->content, file->len);
	free(file);
}

// If any error happens, exists of the right status and prints the error message
t_file	*read_file(char *filename) {
	t_file *file;
	int fd = open(filename, O_RDONLY);
	if (fd == -1)
		error(NULL, OPEN_ERR);
	file = malloc(sizeof(t_file));
	if (!file) {
		close(fd);
		error(NULL, MALLOC_ERR);
	}
	file->len = lseek(fd, 0, SEEK_END);
	if (file->len <= 0) {
		free(file);
		close(fd);
		error(NULL, LSEEK_ERR);
	}
	file->content = mmap(NULL, file->len, PROT_READ, MAP_PRIVATE, fd, 0);
	close(fd);
	if (file->content == MAP_FAILED) {
		free(file);
		error(NULL, MMAP_ERR);
	}
	return (file);
}
