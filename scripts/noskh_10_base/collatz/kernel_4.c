int collatz(int n) {
    unsigned int steps = 0;
    if (n < 2) return steps;
    do {
        steps++;
        if (n % 2 == 0) {
            n /= 2;
        } else {
            n = n * 3 + 1;
        }
    } while (n > 1);
    return steps;
}