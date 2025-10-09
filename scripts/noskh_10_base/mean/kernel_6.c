float mean(float *arr, int n) {
    if (n <= 0) {
        return 0.0f;
    }

    int i;
    float sum = 0.0f;
    for (i = 0; i < (n & ~7); i += 8) {
        sum += arr[i];
        sum += arr[i + 1];
        sum += arr[i + 2];
        sum += arr[i + 3];
        sum += arr[i + 4];
        sum += arr[i + 5];
        sum += arr[i + 6];
        sum += arr[i + 7];
    }

    for (; i < n; ++i) {
        sum += arr[i];
    }
    
    return sum / n;
}