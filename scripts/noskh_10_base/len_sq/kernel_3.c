float len_sq(const float *arr, int size) {
    if (size <= 0) return 0;

    float sum = 0;
    int i;
    for (i = 0; i < (size & ~3); i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i+1] * arr[i+1];
        sum += arr[i+2] * arr[i+2];
        sum += arr[i+3] * arr[i+3];
    }

    for (; i < size; ++i) {
        sum += arr[i] * arr[i];
    }

    return sum;
}