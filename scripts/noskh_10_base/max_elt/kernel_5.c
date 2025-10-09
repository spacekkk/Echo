#include <limits.h>

int max_elt(const int *arr, int n) {
    if (n <= 0) {
        return INT_MIN;
    }
    
    int max_value = INT_MIN;
    
    for (int i = 0; i < n; ++i) {
        if (arr[i] > max_value) {
            max_value = arr[i];
        }
    }
    
    return max_value;
}