int fib_n(int n) {
    int a = 1, b = 1;
    if (n < 2) {
        return 1;
    }
    n++;
    while (n > 2) {
        int temp = a;
        a = a + b;
        b = temp;
        n--;
    }
    return a;
}