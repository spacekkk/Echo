#include <stdbool.h>
#include <stddef.h>

bool mirror_image(const int *arr1, const int *arr2, size_t length) {
    if (length <= 0) {
        return true; 
    }

    size_t i = 0;
    size_t j = length - 1;
    
    while (i < j) {
        if (arr1[i] != arr2[j]) {
            return false; 
        }
        i++;
        j--;
    }

    return true;
}