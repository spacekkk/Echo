void vsub(int *a, int *b, int *c, int n) {
    if (n <= 0) return;
    
    int i = 0;
    if (n >= 8) {
        long long chunks = n / 8;
        long long unrolls = chunks / 2;
        long long remainder_chunks = chunks % 2;
        
        for (i = 0; i < unrolls * 16; i += 16) {
            for (int j = 0; j < 16; j += 4) {
                c[i + j] = a[i + j] - b[i + j];
                c[i + j + 1] = a[i + j + 1] - b[i + j + 1];
                c[i + j + 2] = a[i + j + 2] - b[i + j + 2];
                c[i + j + 3] = a[i + j + 3] - b[i + j + 3];
            }
        }
        for (int j = 0; j < remainder_chunks * 8; j += 4) {
            c[i + j] = a[i + j] - b[i + j];
            c[i + j + 1] = a[i + j + 1] - b[i + j + 1];
            c[i + j + 2] = a[i + j + 2] - b[i + j + 2];
            c[i + j + 3] = a[i + j + 3] - b[i + j + 3];
        }
        i += remainder_chunks * 8;
    }

    for (; i < n; i++) {
        c[i] = a[i] - b[i];
    }
}