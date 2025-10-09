void count_each(int n, int *arr) {
    if (n <= 0) return;
    unsigned int m = 3435973837U;
    do {
        int count = n;
        long long prod = (long long)count * m;
        int div = (int)(prod >> 35);
        int mod = count - (div * 5 + div * 2);
        arr[mod] += 1;
        n = div;
    } while (n > 9);
}