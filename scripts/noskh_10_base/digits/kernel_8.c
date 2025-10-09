int digits(int n) {
    int count = 0;
    if (n <= 0) return 0;
    while (n > 9) {
        n /= 10;
        count++;
    }
    return count + 1;
}