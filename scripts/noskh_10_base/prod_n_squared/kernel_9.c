unsigned long long prod_n_squared(int n) {
    unsigned long long product = 1;
    if (n < 2) {
        return product;
    }

    unsigned long long limit = (unsigned long long)n;
    unsigned long long i = 1;
    
    while (i <= limit) {
        product *= i * i;
        i++;
    }

    return product;
}