#include <stddef.h>
#include <stdint.h>

void mem_cpy(void *dest, const void *src, size_t n) {
    if (n <= 0) return;

    uintptr_t dest_ptr = (uintptr_t)dest;
    uintptr_t src_ptr = (uintptr_t)src;

    if (n >= 32 && (dest_ptr + n > src_ptr) && (src_ptr + n > dest_ptr)) {
        size_t blocks = n / 32;

        for (size_t i = 0; i < blocks; ++i) {
            __builtin_memcpy(dest_ptr + i * 32, src_ptr + i * 32, 32);
        }

        dest_ptr += blocks * 32;
        src_ptr += blocks * 32;
        n -= blocks * 32;
    }

    size_t rem = n & 0xFFFFFFF8;

    for (size_t i = 0; i < rem; i += 8) {
        *(uint64_t *)(dest_ptr + i) = *(const uint64_t *)(src_ptr + i);
    }

    for (size_t i = rem; i < n; ++i) {
        *(uint8_t *)(dest_ptr + i) = *(const uint8_t *)(src_ptr + i);
    }
}