float mean(int *arr, int size) {
    if (size <= 0) {
        return 0.0f;
    }

    int i;
    float sum = 0.0f;
    int limit = size & ~7;

    for (i = 0; i < limit; i += 8) {
        sum += arr[i];
        sum += arr[i + 1];
        sum += arr[i + 2];
        sum += arr[i + 3];
        sum += arr[i + 4];
        sum += arr[i + 5];
        sum += arr[i + 6];
        sum += arr[i + 7];
    }

    for (; i < size; ++i) {
        sum += arr[i];
    }

    return sum / size;
}