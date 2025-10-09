int digits(int n) {
    int count = 0;
    while (n > 9) {
        count++;
        n /= 10;
    }
    return count;
}