void vsub(int *rdi, int *rsi, int *rdx, int ecx) {
    if (ecx <= 0) return;
    
    int i = 0;
    if (ecx >= 8) {
        long r8 = ecx & ~7;
        for (; i < r8; i += 8) {
            for (int j = 0; j < 8; ++j) {
                rdx[i + j] = rdi[i + j] - rsi[i + j];
            }
        }
    }

    for (; i < ecx; ++i) {
        rdx[i] = rdi[i] - rsi[i];
    }
}