#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(void)
{
    size_t size = 100 * 1024 * 1024;
    printf("Process PID: %d\n", getpid());
    printf("Press ENTER to allocate virtual memory...");
    getchar();
    char *buffer = malloc(size);
    if (!buffer) { perror("malloc"); return 1; }
    printf("[MALLOC COMPLETE] Allocated 100MB Virtual Memory.\n");
    printf("Press ENTER to touch physical memory (trigger page faults)...");
    getchar();
    memset(buffer, 'A', size);
    printf("[TOUCH COMPLETE] Written to 100MB Physical Memory.\n");
    printf("Press ENTER to exit...");
    getchar();
    free(buffer);
    return 0;
}
