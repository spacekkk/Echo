unsigned int triangle_sum(unsigned int n) {
    unsigned int sum = 0;
    if (n < 2) return 0;

    unsigned int initial = n - 3;
    if (initial == -1) return 0;

    n -= 2;
    if (n >= 8) {
        unsigned int part_sum = 1;
        unsigned int remaining = 0;
        unsigned int current = 0xFFFFFFFF;
        unsigned int dx = 16;

        unsigned int m8 = n & ~7U;
        unsigned int first = m8 - 1;
        unsigned int part_prod = m8 * 2 + 1;

        unsigned int x0 = 0, x1 = 0, x2 = 0, x8 = 0;

        for (unsigned int i = m8; i != 0; i -= 8) {
            unsigned int v0 = part_prod;
            unsigned int v1 = part_prod - 8;
            unsigned int v2 = part_prod + 8;

            x0 += 8; part_prod -= 1;
            x1 += 8; 
            x2 += 4;
            v0 *= part_sum * 4;
            v1 *= part_sum * 2;
            v2 *= part_sum;
            remaining += ((v0 >> 1) + (v1 >> 1) + (v2 >> 1)) >> 2;
        }

        sum += remaining + (x0 + x1 + x2) / 4;
        if (m8 == n) return sum;
    }
    
    unsigned int mid_point = part_prod - 2;
    unsigned long long dxl = 0x1FFFFFFF;
    dxl += m8;

    unsigned int last_point = m8 - 1;

    for (unsigned int x = 0; x != last_point; ++x, ++m8, ++mid_point, dxl++) {
        unsigned int temp = sum;
        sum = last_point;

        dxl *= m8;
        dxl >>= dx;

        sum += part_prod;
        sum += temp;
        part_prod += 2;
        last_point += 1;
    }

    unsigned int final = dxl * m8;
    final >>= dx;

    sum += final + temp;
  
    return sum;
}