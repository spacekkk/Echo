void fourth_in_place(int *arr, int n) {
    if (n <= 0) return;
    int i = 0;
    int limit = (n >= 8) ? (n & ~7) : 0;
    for (; i < limit; i += 8) {
        for (int j = 0; j < 8; ++j) {
            long long val = arr[i + j];
            val = val * val; 
            val = val * val;
            arr[i + j] = (int)val;
        }
    }
    for (; i < n; ++i) {
        long long val = arr[i];
        val = val * val; 
        val = val * val;
        arr[i] = (int)val;
    }
}