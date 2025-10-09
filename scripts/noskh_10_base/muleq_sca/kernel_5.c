void muleq_sca(int *arr, int multiplier, int count) {
    if (count <= 0) return;
    int i;

    for (i = 0; i + 8 <= count; i += 8) {
        arr[i] *= multiplier;
        arr[i + 1] *= multiplier;
        arr[i + 2] *= multiplier;
        arr[i + 3] *= multiplier;
        arr[i + 4] *= multiplier;
        arr[i + 5] *= multiplier;
        arr[i + 6] *= multiplier;
        arr[i + 7] *= multiplier;
    }

    for (; i < count; ++i) {
        arr[i] *= multiplier;
    }
}