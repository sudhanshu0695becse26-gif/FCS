#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main(void)
{
    pid_t pid = fork();
    if (pid < 0) { perror("fork"); return EXIT_FAILURE; }
    if (pid == 0)
        printf("[CHILD] PID: %d | Parent PID (PPID): %d\n", getpid(), getppid());
    else
        printf("[PARENT] PID: %d | Spawned Child PID: %d\n", getpid(), pid);
    return 0;
}
