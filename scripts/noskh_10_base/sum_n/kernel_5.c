int sum_n(int n) {
    if (n <= 0) {
        return 0;
    }
    int sum = n;
    int temp1 = n - 1;
    int temp2 = n - 2;
    long product = (long)temp1 * temp2;
    int partial_sum = temp1 * temp1;
    sum += partial_sum;
    sum -= (int)(product >> 1);
    return sum;
}