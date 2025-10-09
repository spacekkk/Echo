void vcopy(int *src, int *dest, int n) {
    int i;
    if (n <= 0) return;

    if (n >= 8) {
        if ((dest + n) > src && (src + n) > dest) goto small_copy;
        
        int block_count = (n - 1) / 8 + 1;
        int tail_count = n % 8;

        for (i = 0; i < block_count - 1; i++) {
            __builtin_memcpy(&dest[i * 8], &src[i * 8], 8 * sizeof(int));
        }
        
        int *stdst = &dest[i * 8];
        int *stsrc = &src[i * 8];
        
        if (tail_count > 0) {
            __builtin_memcpy(stdst, stsrc, tail_count * sizeof(int));
        }
        return;
    }
    
small_copy:
    for (i = 0; i < n; i++) {
        dest[i] = src[i];
    }
}