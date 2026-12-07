#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main(void)
{
    pid_t pid = fork();
    if (pid < 0) { perror("fork"); return EXIT_FAILURE; }
    if (pid == 0) {
        printf("[CHILD] Replacing process image with 'ls -l'...\n");
        fflush(stdout);
        execlp("ls", "ls", "-l", NULL);
        perror("execlp");
        _exit(EXIT_FAILURE);
    }
    printf("[PARENT] Child spawned. Parent continuing execution...\n");
    return 0;
}
