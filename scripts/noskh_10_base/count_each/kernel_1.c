void count_each(int n, int *array) {
    if (n <= 0) {
        return;
    }
    while (1) {
        int temp = (long long)n * 3435973837LL >> 35;
        int index = n - (temp + temp * 4);
        array[index]++;
        if (n <= 9) {
            break;
        }
        n = temp;
    }
}