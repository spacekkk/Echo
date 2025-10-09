void count_each(int n, int *arr) {
    if (n <= 0) return;

    int temp = n;
    unsigned long long factor = 3435973837ULL;

    while (1) {
        int division = (int)((factor * temp) >> 35);
        int modulo = temp - ((division << 3) + (division << 1));
        arr[modulo] += 1;
        if (temp <= 9) break;
        temp = division;
    }
}