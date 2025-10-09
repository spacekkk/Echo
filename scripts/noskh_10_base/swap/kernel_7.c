void swap(int *a, int *b, int n) {
    if (n <= 0) return;

    int i;
    if (n < 8) {
        for (i = 0; i < n; i++) {
            int temp = a[i];
            a[i] = b[i];
            b[i] = temp;
        }
    } else if ((uintptr_t)(a + n) <= (uintptr_t)b || (uintptr_t)(b + n) <= (uintptr_t)a) {
        for (i = 0; i < n; i++) {
            int temp = a[i];
            a[i] = b[i];
            b[i] = temp;
        }
    } else {
        int chunks = n / 8;
        for (i = 0; i < chunks * 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                int temp1 = a[i + j];
                int temp2 = a[i + j + 1];
                a[i + j] = b[i + j];
                a[i + j + 1] = b[i + j + 1];
                b[i + j] = temp1;
                b[i + j + 1] = temp2;
            }
        }
        if (n & 1) {
            int temp = a[n - 1];
            a[n - 1] = b[n - 1];
            b[n - 1] = temp;
        }
    }
}