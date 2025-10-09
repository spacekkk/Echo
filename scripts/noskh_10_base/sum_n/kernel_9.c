int sum_n(int n) {
    if (n <= 0) 
        return 0;
    int a = n - 1;
    int b = n - 2;
    int product = a * b;
    a = a * a;
    product >>= 1;
    a += n;
    a -= product;
    return a;
}