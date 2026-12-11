#include <errno.h>
#include <sys/stat.h>

static int unsupported(void)
{
    errno = EBADF;
    return -1;
}

int _close(int file)
{
    (void)file;
    return unsupported();
}

int _fstat(int file, struct stat *status)
{
    if (file < 0 || file > 2) {
        return unsupported();
    }
    status->st_mode = 0020000; // S_IFCHR у newlib.
    return 0;
}

int _isatty(int file)
{
    return file >= 0 && file <= 2;
}

int _lseek(int file, int offset, int origin)
{
    (void)file;
    (void)offset;
    (void)origin;
    errno = ESPIPE;
    return -1;
}

int _read(int file, char *buffer, int length)
{
    (void)file;
    (void)buffer;
    (void)length;
    return unsupported();
}
