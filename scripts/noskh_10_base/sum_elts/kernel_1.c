int sum_elts(int* arr, int n) {
    int sum = 0;
    if (n <= 0) return 0;

    int limit = n & ~7;
    int i = 0;

    for (; i < limit; i += 8) {
        sum += arr[i] + arr[i + 1] + arr[i + 2] + arr[i + 3]
               + arr[i + 4] + arr[i + 5] + arr[i + 6] + arr[i + 7];
    }
    
    for (; i < n; i++) {
        sum += arr[i];
    }

    return sum;
}