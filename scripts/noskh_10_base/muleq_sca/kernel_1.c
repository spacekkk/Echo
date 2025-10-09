void muleq_sca(int *arr, int b, int n) {
    if (n <= 0) return;

    int i = 0;
    if (n >= 8) {
        int bulk_size = n & ~7;
        int64_t *bulk_ptr = (int64_t *)arr;
        int64_t mask = 0xFFFFFFFFFFFFFFFF;

        for (i = 0; i < bulk_size; i += 8) {
            bulk_ptr[i / 2 + 0] *= b;
            bulk_ptr[i / 2 + 1] *= b;
            bulk_ptr[i / 2 + 2] *= b;
            bulk_ptr[i / 2 + 3] *= b;
        }

        if (bulk_size & 7) {
            i = bulk_size - 8;
            for (; i < n; i++) {
                arr[i] *= b;
            }
        }
    }

    for (; i < n; i++) {
        arr[i] *= b;
    }
}