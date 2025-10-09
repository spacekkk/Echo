void w_vec(float *a, float *b, float *c, float scalar, int n) {
    if (n <= 0) return;
    
    int i = 0;
    if (n >= 8) {
        int blocks = n / 8;
        int remain = n % 8;
        for (int j = 0; j < blocks; j++) {
            for (int k = 0; k < 8; k++, i++) {
                c[i] = a[i] * scalar + b[i];
            }
        }
        if (remain > 0) {
            for (int k = 0; k < remain; k++, i++) {
                c[i] = a[i] * scalar + b[i];
            }
        }
    } else {
        for (i = 0; i < n; i++) {
            c[i] = a[i] * scalar + b[i];
        }
    }
}