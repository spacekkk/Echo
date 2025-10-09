int fib_n(int n) {
    if (n < 2) return 1;
    n++;
    int current = 1;
    int previous = 1;
    while (n > 2) {
        int temp = current;
        current = current - previous + current;
        n--;
        previous = temp - previous;
    }
    return current;
}