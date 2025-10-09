unsigned int binary_digits(unsigned int n) {
    unsigned int count = 1;
    if (n < 2) {
        return count;
    }
    unsigned int temp = n;
    while (temp > 3) {
        count++;
        temp >>= 1;
    }
    return count;
}