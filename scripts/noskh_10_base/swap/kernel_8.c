void swap(int *a, int *b, int n) {
    if (n <= 0) return;

    if (n >= 8) {
        if ((a + n > b) && (b + n > a)) {
            int blocks = n / 8;
            for (int i = 0; i < blocks; ++i) {
                for (int j = 0; j < 8; ++j) {
                    int temp = a[i*8 + j];
                    a[i*8 + j] = b[i*8 + j];
                    b[i*8 + j] = temp;
                }
            }
            int remainder = n % 8;
            a += blocks * 8;
            b += blocks * 8;
            n = remainder;
        }
    }

    for (int i = 0; i < n; ++i) {
        int temp = a[i];
        a[i] = b[i];
        b[i] = temp;
    }
}