int digits(int x) {
    unsigned int count = 0;
    if (x <= 0) return 0;
    const unsigned int magic_number = 3435973837U;
    while (x > 9) {
        count++;
        x = (unsigned int)((unsigned long long)x * magic_number >> 35);
    }
    count++;
    return count;
}