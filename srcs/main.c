
// This is here solely to test the Makefile behaviour regarding compilation of C and ASN
int	ft_write(int fd, char *s, int len);

int main() {
	ft_write(1, "Hello Woody\n", 12);
	return (0);
}
