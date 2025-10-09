#include <stdint.h>

int prod_elts(int *arr, int n) {
    if (n <= 0) 
        return 1;

    int prod = 1;
    int i = 0;
    
    while (i <= n - 8) {
        uint64_t part_product = 1;
        for (int j = i; j < i + 8; j++) {
            part_product *= arr[j];
        }
        if (part_product > 0) {
            part_product &= 0xFFFFFFFF;
            prod *= (int)part_product;
        }
        
        i += 8;
    }
    
    for (; i < n; i++) {
        prod *= arr[i];
    }

    return prod;
}