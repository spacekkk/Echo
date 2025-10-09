int collatz(int n) {
    int steps = 0;
    while (n >= 2) {
        steps++;
        if (n % 2 == 0) {
            n = n / 2;
        } else {
            n = 3 * n + 1;
        }
    }
    return steps;
}