void square_root(float *arr, int length) {
    if (length <= 0) return;

    int full_batches = length & ~3;
    int remainder = length & 3;
    int i = 0;

    for (; i < full_batches; i += 4) {
        if (arr[i] > 0) arr[i] = sqrtf(arr[i]);
        if (arr[i + 1] > 0) arr[i + 1] = sqrtf(arr[i + 1]);
        if (arr[i + 2] > 0) arr[i + 2] = sqrtf(arr[i + 2]);
        if (arr[i + 3] > 0) arr[i + 3] = sqrtf(arr[i + 3]);
    }

    for (; remainder > 0; i++, remainder--) {
        if (arr[i] > 0) arr[i] = sqrtf(arr[i]);
    }
}