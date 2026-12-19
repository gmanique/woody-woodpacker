
#include "utilsLibc.h"

size_t	ft_strlen(const char *s) {
	const char *st = s;
	while(*st)
		st++;
	return ((size_t)(st - s));
}
