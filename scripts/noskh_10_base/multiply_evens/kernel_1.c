void multiply_evens(int *a, int *b, int *result, int n) {
    if (n <= 0) return;
    int n_even = (n % 2 == 0) ? n : n - 1;
    int i = 0;
    while (i < n_even) {
        int temp1 = a[i] - b[i];
        if (temp1 % 2 == 0) {
            *result = (*b) * temp1;
            int temp2 = a[i + 1] - b[i + 1];
            if (temp2 % 2 == 0) {
                *result = (*b) * temp2;
            }
        }
        i += 2;
    }
    if (n % 2 != 0) {
        int temp = a[n_even] - b[n_even];
        if (temp % 2 == 0) {
            *result = (*b) * temp;
        }
    }
}