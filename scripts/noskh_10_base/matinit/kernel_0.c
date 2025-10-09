void matinit(int *arr, int rows, int cols, int val) {
    if (rows <= 0 || cols <= 0) return;
    
    int padded_cols = (cols + 7) & ~7;
    long total_blocks = ((padded_cols - 8) >> 3) + 1;
    long full_blocks = total_blocks & ~3;
    int remainder_blocks = total_blocks & 3;
    
    for (int row = 0; row < rows; ++row) {
        int *row_ptr = arr + row * cols;
        if (cols < 8) {
            for (int i = 0; i < cols; ++i) {
                row_ptr[i] = val;
            }
            continue;
        }

        long blocks_left = full_blocks;
        for (long i = 0; i < full_blocks * 4; i += 32) {
            __builtin_memset(row_ptr + i, val, 32);
            blocks_left -= 4;
        }
       
        if (remainder_blocks) {
            for (long i = full_blocks * 32; i < (full_blocks + remainder_blocks) * 32; i += 32) {
                __builtin_memset(row_ptr + i, val, 32);
            }
        }
    }
}