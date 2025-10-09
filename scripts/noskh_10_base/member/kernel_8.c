#include <stdbool.h>

bool member(const int *arr, int len, int value) {
    if (len <= 0) return false;

    int n = len;
    int blocks = n / 8;
    int remainder = n % 8;

    int i = 0;
    for (; blocks > 0; --blocks) {
        if (arr[i] == value || arr[i + 1] == value || arr[i + 2] == value || arr[i + 3] == value ||
            arr[i + 4] == value || arr[i + 5] == value || arr[i + 6] == value || arr[i + 7] == value) {
            return true;
        }
        i += 8;
    }

    for (; remainder > 0; --remainder) {
        if (arr[i] == value) {
            return true;
        }
        ++i;
    }

    return false;
}