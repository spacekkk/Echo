int fib_n(int n) {
    if (n < 2) {
        return 1;
    }
    int a = 1, b = 1, temp;
    n++;
    while (n > 2) {
        temp = b;
        b = a + b;
        a = temp;
        n--;
    }
    return b;
}