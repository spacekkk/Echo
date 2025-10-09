#include <stdint.h>

uint64_t n_m_prod(int n, int m) {
    uint64_t result = 1;
    if (n >= m) return result;

    int diff = m - n;
    if (diff < 8) {
        for (int i = n; i < m; ++i) {
            result *= i;
        }
        return result;
    }

    uint64_t prod[8];
    for (int i = 0; i < 8; ++i) {
        prod[i] = n + i;
    }

    for (int i = 8; i <= diff; i += 8) {
        for (int j = 0; j < 8; ++j) {
            result *= prod[j];
            prod[j] += 8;
        }
    }

    for (int i = 8 * (diff / 8); i < diff; ++i) {
        result *= (n + i);
    }
    
    return result;
}