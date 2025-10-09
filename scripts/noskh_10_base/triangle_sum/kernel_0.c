unsigned int triangle_sum(int n) {
    unsigned int sum = 0;
    if (n < 2) 
        return 0;

    int adjusted_n = n - 2;
    if (adjusted_n >= 8) {
        for (int i = (adjusted_n / 8) * 8; i >= 0; i -= 8) {
            sum += i * (i + 1) / 2;
        }
    }

    for (int i = -1; i < adjusted_n; i++) {
        sum += (i + 1) * (i + 2) / 2;
    }

    return sum;
}