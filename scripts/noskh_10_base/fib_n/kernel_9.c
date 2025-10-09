int fib_n(int n) {
    if (n < 2) return 1;

    int a = 1, b = 1, temp;
    n++; // Adjust because original code adds 1 to %edi

    while (n > 2) {
        temp = a + b;
        b = a;
        a = temp;
        n--;
    }

    return a;
}