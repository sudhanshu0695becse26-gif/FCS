#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main(void)
{
    int status;
    pid_t pid = fork();
    if (pid < 0) { perror("fork"); return EXIT_FAILURE; }
    if (pid == 0) {
        printf("[CHILD] Working... sleeping for 2 seconds.\n");
        sleep(2);
        printf("[CHILD] Exiting with status code 42.\n");
        exit(42);
    }
    printf("[PARENT] Waiting for child (PID: %d) to complete...\n", pid);
    pid_t ended = wait(&status);
    if (ended < 0) { perror("wait"); return EXIT_FAILURE; }
    if (WIFEXITED(status))
        printf("[PARENT] Child PID %d finished normally with exit code: %d\n",
               ended, WEXITSTATUS(status));
    return 0;
}
