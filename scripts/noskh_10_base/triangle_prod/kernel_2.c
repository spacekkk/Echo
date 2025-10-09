unsigned int triangle_prod(unsigned int n) {
    unsigned int prod = 1;
    if (n < 2) {
        return prod;
    }
    
    unsigned int t = 1;
    for (unsigned int i = 2; i <= n; ++i) {
        t += i;
        if (i <= 8) {
            for (unsigned int j = 1; j <= t; ++j) {
                prod *= j;
            }
        } else {
            // Simplified computation for larger values
            unsigned int k = t;
            while (k > 1) {
                prod *= k;
                --k;
            }
        }
    }
    
    return prod;
}