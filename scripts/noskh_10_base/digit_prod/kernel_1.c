int digit_prod(int n) {
    int result = 1;
    if (n < 2) return result;
    do {
        int temp = n;
        int r = temp - (temp / 10) * 10;
        result *= r;
        n = temp / 10;
    } while (n > 0);
    return result;
}