void muleq_sca(int *arr, int multiplier, int count) {
    if (count <= 0) return;

    int limit = count;
    if (count >= 8) {
        int vectorized_count = count & ~7;
        long i;
        for (i = 0; i < vectorized_count; i += 8) {
            arr[i] *= multiplier;
            arr[i + 1] *= multiplier;
            arr[i + 2] *= multiplier;
            arr[i + 3] *= multiplier;
            arr[i + 4] *= multiplier;
            arr[i + 5] *= multiplier;
            arr[i + 6] *= multiplier;
            arr[i + 7] *= multiplier;
        }
        if (count & 1) {
            arr[i] *= multiplier;
            arr[i + 1] *= multiplier;
        } else {
            arr[i] *= multiplier;
        }
    }

    for (int i = count & ~7; i < limit; ++i) {
        arr[i] *= multiplier;
    }
}