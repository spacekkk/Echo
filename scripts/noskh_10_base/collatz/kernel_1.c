int collatz(int n) {
    int count = 0;
    while (n >= 2) {
        count++;
        if (n % 2) {
            n = n * 3 + 1;
        } else {
            n /= 2;
        }
    }
    return count;
}