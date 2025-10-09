#include <stdint.h>

uint64_t fact_fact(int n) {
    uint64_t result = 1;
    int limit = 2;
    
    if (n < limit) {
        return result;
    }
    
    int temp = n;
    while (temp > limit) {
        result *= temp;
        temp--;
    }
    
    for (int i = n; i >= limit; i -= 2) {
        int64_t product1 = 1;
        int64_t product2 = 1;
        
        if (i >= limit + 1) {
            product1 = i;
            product2 = i - 1;
        }
        
        result *= product1 * product2;
    }
    
    return result;
}