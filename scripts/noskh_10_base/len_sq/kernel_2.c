float len_sq(const float *arr, int len) {
    if (len <= 0) {
        return 0.0f;
    }

    float sum = 0.0f;
    int i = 0;

    for (; i <= len - 4; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }

    for (; i < len; ++i) {
        sum += arr[i] * arr[i];
    }

    return sum;
}