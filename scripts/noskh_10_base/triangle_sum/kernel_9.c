int triangle_sum(int n) {
    int sum = 0;
    if (n < 2) return sum;

    int m = n - 2;
    if (m < 8) {
        int i = 1, j = 4294967295;
        for (; m != 0; --m) {
            sum += i + j / 2;
            i += 2;
            ++j;
        }
        return sum + j / 2;
    } else {
        while (m >= 8) {
            sum += (m * (m + 1)) / 2;
            m -= 8;
        }
        int k = 0;
        int j = 1;
        for (int i = m; i > 0; i -= 2, j += 2, ++k) {
            sum += i;
            sum += (j * (j + 1)) / 2;
        }
    }
    return sum;
}