void subeq(int *dst, const int *src, size_t len) {
    if (len <= 0) return;
    
    size_t i = 0;
    size_t limit = len / 8;
    size_t rem_elements = len % 8;
    size_t aligned_limit = len - rem_elements;

    // Perform 8-at-a-time operations
    while (i < aligned_limit) {
        dst[i] -= src[i];
        dst[i + 1] -= src[i + 1];
        dst[i + 2] -= src[i + 2];
        dst[i + 3] -= src[i + 3];
        dst[i + 4] -= src[i + 4];
        dst[i + 5] -= src[i + 5];
        dst[i + 6] -= src[i + 6];
        dst[i + 7] -= src[i + 7];
        i += 8;
    }
    
    // Process any remaining elements
    while (i < len) {
        dst[i] -= src[i];
        i++;
    }
}