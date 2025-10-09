unsigned int triangle_prod(unsigned int n) {
    unsigned int result = 1;
    if (n < 2) {
        return result;
    }
    
    for (unsigned int i = 2; i <= n; i++) {
        result *= i;
    }

    return result;
}