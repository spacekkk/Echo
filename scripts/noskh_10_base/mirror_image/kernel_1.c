#include <stdbool.h>
#include <string.h>

bool mirror_image(int *src, int *dest, int n) {
    if (n <= 0) return true;
    
    int i = 0;
    int half_n = n / 2;
    
    while (i < half_n) {
        if (src[i] != dest[n - 1 - i]) return false;
        i++;
    }
    
    if (n % 2 == 1) {
        if (src[half_n] != dest[half_n]) return false;
    }
    
    return true;
}