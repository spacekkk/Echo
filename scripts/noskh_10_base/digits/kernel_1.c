int digits(int n) {
    int count = 0;
    if (n > 0) {
        do {
            count++;
            n /= 10;
        } while (n > 9);
    }
    return count;
}