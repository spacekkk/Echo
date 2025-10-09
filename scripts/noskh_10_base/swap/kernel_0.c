void swap(int *a, int *b, int n) {
    if (n <= 0) return;
    
    if (n < 8 || (a + n <= b || b + n <= a)) {
        for (int i = 0; i < n; i++) {
            int temp = a[i];
            a[i] = b[i];
            b[i] = temp;
        }
    } else {
        int q = n / 8;
        int r = n % 8;
        
        for (int i = 0; i < q; i++) {
            int* a_ptr = a + i * 8;
            int* b_ptr = b + i * 8;
            for (int j = 0; j < 8; j++) {
                int temp = a_ptr[j];
                a_ptr[j] = b_ptr[j];
                b_ptr[j] = temp;
            }
        }

        if (r > 0) {
            int* a_ptr = a + q * 8;
            int* b_ptr = b + q * 8;
            for (int j = 0; j < r; j++) {
                int temp = a_ptr[j];
                a_ptr[j] = b_ptr[j];
                b_ptr[j] = temp;
            }
        }
    }
}