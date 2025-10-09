int digits(int n) {
    int count = 0;
    if (n <= 0) return 0;
    while (1) {
        count++;
        long long temp = (long long)n * 3435973837;
        n = temp >> 35;
        if (n <= 9) break;
    }
    return count;
}