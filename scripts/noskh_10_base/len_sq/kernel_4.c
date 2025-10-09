float len_sq(const float *arr, int n) {
    if (n <= 0) {
        return 0.0f;
    }
    float sum = 0.0f;
    int i;
    for (i = 0; i <= n - 4; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }
    while (i < n) {
        sum += arr[i] * arr[i];
        i++;
    }
    return sum;
}