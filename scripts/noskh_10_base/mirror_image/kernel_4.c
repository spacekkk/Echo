#include <stdbool.h>
#include <stddef.h>

bool mirror_image(int *arr1, int *arr2, size_t n) {
    if (n <= 0) return true;

    size_t i = 0;
    size_t j = n - 1;
    
    while (i < j) {
        if (arr1[i] != arr2[j]) {
            return false;
        }
        i++;
        j--;
    }
    
    if (n % 2 != 0) {
        if (arr1[i] != arr2[i]) {
            return false;
        }
    }

    return true;
}