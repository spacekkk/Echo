int binary_digits(int n) {
    int count = 1;
    if (n < 2) {
        return count;
    }
    count = 1;
    int temp = n;
    do {
        count++;
        temp >>= 1;
    } while (temp > 3);
    return count;
}