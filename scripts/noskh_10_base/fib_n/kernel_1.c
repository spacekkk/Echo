int fib_n(int n) {
    if (n < 2) {
        return 1;
    }
    n++;
    int a = 1;
    int b = 1;
    while (n > 2) {
        int temp = a;
        a = a + b;
        b = temp;
        n--;
    }
    return a;
}