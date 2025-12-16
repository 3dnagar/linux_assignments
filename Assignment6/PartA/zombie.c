#include <unistd.h>
#include <sys/types.h>

int main() {
    if (fork() == 0) {
        // Child exits immediately
        _exit(0);
    } else {
        // Parent sleeps and does NOT wait
        sleep(300);
    }
    return 0;
}
