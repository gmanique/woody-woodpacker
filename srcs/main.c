
#include "read.h"
#include "error.h"

int	ft_write(int fd, char *s, int len);

int main(int ac, char **av) {
	if (ac == 1)
		error(NULL, MISSING_ARG_ERR);
	t_file *binFile = read_file(av[1]); 
	ft_write(1, binFile->content, binFile->len);
	free_file(binFile);
	return (0);
}
