void subeq(int *dest, int *src, unsigned int n) {
    if (n <= 0)
        return;
    
    unsigned int i = 0;
    unsigned int offset;
    
    if (n >= 8) {
        unsigned int n_8 = (n & ~7);
        
        for (offset = 0; offset < (n_8 >> 3); ++offset) {
            for (unsigned int j = 0; j < 8; ++j) {
                dest[i + j] -= src[i + j];
            }
            i += 8;
        }
    }
    
    for (; i < n; ++i) {
        dest[i] -= src[i];
    }
}