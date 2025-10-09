void negate(int *arr, int size) {
    if (size <= 0) return;
    int i = 0;
    if (size >= 8) {
        int n_blocks = size / 8;
        int rem = size % 8;
        for (int j = 0; j < n_blocks; ++j) {
            for (int k = 0; k < 8; ++k) {
                arr[i] = -arr[i];
                i++;
            }
        }
        if (rem > 0) {
            for (int j = 0; j < rem; ++j) {
                arr[i] = -arr[i];
                i++;
            }
        }
    } else {
        while (i < size) {
            arr[i] = -arr[i];
            i++;
        }
    }
}