unsigned int triangle_sum(int n) {
    unsigned int sum = 0;
    if (n < 2) return sum;

    int end = n - 3;
    if (end == -1) return sum;

    int m = n - 2;
    if (m < 8) {
        int t = 1, i = 0;
        unsigned int max_val = 4294967295;
        while (i <= m) {
            sum += t * (max_val >> 1);
            t += 2;
            i++;
        }
        return sum;
    }

    int a = m & -8;
    int e = (a * 2) + 1;
    unsigned int xmm_res[4] = {0, 0, 0, 0}; // Simulating the SIMD register results
    while (a >= 0) {
        xmm_res[0] += a * ((max_val >> 1) + 1);
        xmm_res[1] += (a+2) * ((max_val >> 1) + 1);
        xmm_res[2] += (a+4) * ((max_val >> 1) + 1);
        xmm_res[3] += (a+6) * ((max_val >> 1) + 1);
        a -= 8;
    }
    sum = xmm_res[0] + xmm_res[1] + xmm_res[2] + xmm_res[3];
   
    if (m == end) return sum;

    int b = e - 2;
    int r = a;
    unsigned long long x = 8589934591ULL + r;
    int y = b;

    do {
        int prev = sum;
        r += sum * x >> 32;
        sum += b + prev;
        r += (b + 2) * (x + r) >> 32;
        x++;
        b++;
        y++;
        if (end == y) break;
    } while (1);

    return sum + r * x >> 32 + 2;
}