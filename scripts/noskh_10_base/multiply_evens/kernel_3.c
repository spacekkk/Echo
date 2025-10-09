void multiply_evens(int *dest, int *arr1, int *arr2, int n) {
    if (n <= 0) return;

    int limit = n & -2;
    for (int i = 0; i < limit; i += 2) {
        int diff1 = arr1[i] - arr2[i];
        if (diff1 % 2 == 0) {
            dest[i] = diff1 * arr2[0];
        }
        int diff2 = arr1[i + 1] - arr2[i + 1];
        if (diff2 % 2 == 0) {
            dest[i + 1] = diff2 * arr2[0];
        }
    }

    if (n > limit) {
        int diff = arr1[n - 1] - arr2[n - 1];
        if (diff % 2 == 0) {
            dest[n - 1] = diff * arr2[0];
        }
    }
}