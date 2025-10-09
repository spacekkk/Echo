int eq(int *a, int *b, int n) {
    if (n <= 0) {
        return 1;
    }

    int n_align = n & ~7;
    if (n >= 8) {
        for (int i = 0; i < n_align; i += 8) {
            if (a[i] != b[i] || a[i+1] != b[i+1] || a[i+2] != b[i+2] || a[i+3] != b[i+3] ||
                a[i+4] != b[i+4] || a[i+5] != b[i+5] || a[i+6] != b[i+6] || a[i+7] != b[i+7]) {
                return 0;
            }
        }
    }

    for (int i = n_align; i < n; i++) {
        if (a[i] != b[i]) {
            return 0;
        }
    }
    
    return 1;
}