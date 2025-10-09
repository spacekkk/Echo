unsigned int triangle_prod(unsigned int n) {
    unsigned int result = 1;
    unsigned int i = 1;
    
    if (n < 2) return 1;
    
    while (i < n) {
        unsigned int j = 1;
        while (j <= i) {
            result *= j;
            j++;
        }
        i++;
    }
    return result;
}