int binary_digits(int n) {
    int count = 1;
    if (n < 2) {
        return count;
    }
    int temp = n;
    while (temp > 3) {
        count++;
        temp >>= 1;
    }
    return count;
}