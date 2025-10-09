int fact(int n) {
    if (n < 2) return 1;
    int r = 1;
    while (n > 1) {
        r *= n--;
    }
    return r;
}