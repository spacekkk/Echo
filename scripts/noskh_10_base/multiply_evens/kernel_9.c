void multiply_evens(int *dst, int *arr1, int *arr2, int n) {
    if (n <= 0) return;

    int i = 0;
    int limit = n & ~1;

    while (i < limit) {
        int diff1 = arr1[i] - arr2[i];
        if ((diff1 & 1) == 0) {
            *dst = diff1 * arr2[0];
            int diff2 = arr1[i + 1] - arr2[i + 1];
            if ((diff2 & 1) == 0) {
                *dst = diff2 * arr2[0];
            }
        }
        i += 2;
    }

    if (n & 1) {
        int diff = arr1[i] - arr2[i];
        if ((diff & 1) == 0) {
            *dst = diff * arr2[0];
        }
    }
}