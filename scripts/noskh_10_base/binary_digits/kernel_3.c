int binary_digits(int n) {
    int count = 1;
    if (n < 2) {
        return count;
    }
    count = 1;
    int temp = n;
    while (temp > 3) {
        count++;
        temp >>= 1;
        n = temp;
    }
    return count;
}