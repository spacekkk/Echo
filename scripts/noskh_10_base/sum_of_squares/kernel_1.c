int sum_of_squares(const int* arr, int size) {
    if (size <= 0) return 0;

    long long sum = 0;
    int i = 0;

    int limit = size & (~7);
    for (; i < limit; i += 8) {
        sum += (long long) arr[i] * arr[i];
        sum += (long long) arr[i+1] * arr[i+1];
        sum += (long long) arr[i+2] * arr[i+2];
        sum += (long long) arr[i+3] * arr[i+3];
        sum += (long long) arr[i+4] * arr[i+4];
        sum += (long long) arr[i+5] * arr[i+5];
        sum += (long long) arr[i+6] * arr[i+6];
        sum += (long long) arr[i+7] * arr[i+7];
    }

    for (; i < size; ++i) {
        sum += (long long) arr[i] * arr[i];
    }

    return (int)sum;
}