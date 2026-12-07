#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>

int main(void)
{
    if (mallopt(M_MMAP_THRESHOLD, 128 * 1024) == 0)
        fprintf(stderr, "Note: allocator threshold setting may not be supported.\n");
    printf("PID: %d\n\n", getpid());
    size_t small_size = 10 * 1024;
    printf("1. Requesting Small Allocation (%zu bytes)...\n", small_size);
    void *small_ptr = malloc(small_size);
    if (!small_ptr) { perror("small malloc"); return 1; }
    printf("   Address: %p (small allocation)\n\n", small_ptr);
    size_t large_size = 500 * 1024;
    printf("2. Requesting Large Allocation (%zu bytes)...\n", large_size);
    void *large_ptr = malloc(large_size);
    if (!large_ptr) { perror("large malloc"); free(small_ptr); return 1; }
    printf("   Address: %p (large allocation)\n\n", large_ptr);
    printf("3. Freeing Small Allocation...\n");
    free(small_ptr);
    printf("4. Freeing Large Allocation...\n");
    free(large_ptr);
    return 0;
}
