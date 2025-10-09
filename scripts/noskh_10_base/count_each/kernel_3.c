void count_each(int n, int *array) {
    if (n <= 0) {
        return;
    }

    unsigned long long magic_number = 3435973837ULL;
    do {
        int quotient = ((unsigned long long)n * magic_number) >> 35;
        int remainder = n - (quotient * 5 + quotient);
        array[remainder]++;
        n = quotient;
    } while (n > 9);
}