int digits(int n) {
    int count = 0;
    if (n <= 0) return 0;
    do {
        count++;
        n = (n * (long long)3435973837) >> 35;
    } while (n > 9);
    return count;
}