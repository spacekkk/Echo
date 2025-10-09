float mean(float *arr, int len) {
    if (len <= 0) {
        return 0.0f;
    }

    int vec_end = len & ~7;
    float sum = 0.0f;
    int i = 0;

    for (; i < vec_end; i += 8) {
        sum += arr[i];
        sum += arr[i + 1];
        sum += arr[i + 2];
        sum += arr[i + 3];
        sum += arr[i + 4];
        sum += arr[i + 5];
        sum += arr[i + 6];
        sum += arr[i + 7];
    }

    for (; i < len; i++) {
        sum += arr[i];
    }

    return sum / (float)len;
}