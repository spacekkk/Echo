int collatz(int n) {
    int count = 0;
    if (n < 2) return 0;
    count = 0;
    while (n > 1) {
        count++;
        if (n % 2 == 0) {
            n = n / 2;
        } else {
            n = 3 * n + 1;
        }
    }
    return count;
}