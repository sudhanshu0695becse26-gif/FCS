#define _DEFAULT_SOURCE
#include <stdio.h>
#include <unistd.h>
#include <stdint.h>

int main(void)
{
    void *start = sbrk(0);
    printf("[START] Current Program Break: %p\n", start);
    intptr_t increment = 131072;
    void *previous = sbrk(increment);
    if (previous == (void *)-1) { perror("sbrk"); return 1; }
    void *after = sbrk(0);
    printf("[AFTER sbrk(+128KB)]\n");
    printf("  Previous Break : %p\n", previous);
    printf("  New Break      : %p\n", after);
    printf("  Address Offset : %ld bytes\n", (long)((char *)after - (char *)previous));
    if (sbrk(-increment) == (void *)-1) { perror("sbrk restore"); return 1; }
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
