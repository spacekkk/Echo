int fact(int n) {
    if (n < 2) {
        return 1;
    }
    
    int result = 1;
    
    while (n > 1) {
        result *= n;
        n--;
    }
    
    return result;
}