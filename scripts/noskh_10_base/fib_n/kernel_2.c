int fib_n(int n) {
    if (n < 2) {
        return 1;
    }
    int a = 1, b = 1;
    n++;
    while (n > 2) {
        int temp = a;
        a = a + b;
        b = temp;
        n--;
    }
    return a;
}