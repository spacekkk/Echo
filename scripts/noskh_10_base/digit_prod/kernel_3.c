int digit_prod(int num) {
    int product = 1;
    if (num < 2) {
        return product;
    }

    while (num > 19) {
        int q = ((unsigned long long)num * 3435973837ULL) >> 35;
        int r = num - q * 10;
        product *= r;
        num = q;
    }

    return product;
}