float mean(int n, float *arr) {
    if (n <= 0)
        return 0.0f;
    int count = n;
    float sum = 0.0f;
    int i = 0;
    for (; i <= count - 8; i += 8) {
        sum += arr[i] + arr[i+1] + arr[i+2] + arr[i+3] + arr[i+4] + arr[i+5] + arr[i+6] + arr[i+7];
    }
    for (; i < count; i++) {
        sum += arr[i];
    }
    return sum / n;
}