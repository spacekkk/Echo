void* mem_cpy(void* dst, const void* src, size_t n) {
    if (n <= 0) return dst;

    unsigned char* d = (unsigned char*)dst;
    const unsigned char* s = (const unsigned char*)src;

    if (n >= 8 && ((d + n <= s) || (s + n <= d))) {
        size_t large_blocks = n / 128;
        size_t remainder = n % 128;
        size_t mid_blocks = (remainder >= 32) ? ((remainder / 32) * 32) : 0;
        size_t small_blocks = n - mid_blocks;

        for (size_t i = 0; i < large_blocks; ++i) {
            __builtin_memcpy(d + i * 128, s + i * 128, 128);
        }

        s += large_blocks * 128;
        d += large_blocks * 128;

        for (size_t i = 0; i < mid_blocks / 32; ++i) {
            __builtin_memcpy(d + i * 32, s + i * 32, 32);
        }

        s += mid_blocks;
        d += mid_blocks;

        size_t remaining_bytes = small_blocks % 8;
        size_t blocks_of_8 = small_blocks / 8;

        for (size_t i = 0; i < blocks_of_8; ++i) {
            *(uint64_t*)(d + i * 8) = *(const uint64_t*)(s + i * 8);
        }

        s += blocks_of_8 * 8;
        d += blocks_of_8 * 8;

        for (size_t i = 0; i < remaining_bytes; ++i) {
            d[i] = s[i];
        }
    } else {
        for (size_t i = 0; i < n; ++i) {
            d[i] = s[i];
        }
    }

    return dst;
}