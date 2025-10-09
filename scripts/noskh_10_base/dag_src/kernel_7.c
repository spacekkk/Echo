#include <stdbool.h>
#include <stddef.h>

bool dag_src(const int *input, size_t n, int *result_array) {
    if (n <= 0) return false;
  
    size_t i = 0;
    while (i < n) {
        bool is_dag = true;

        for (size_t j = 0; j < n; ++j) {
            if (input[j] != 0) {
                is_dag = false;
                break;
            }
        }

        result_array[i] = ((int)is_dag);
        i++;
    }

    return true;
}