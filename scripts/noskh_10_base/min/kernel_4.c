int min(int *array, int length) {
    if (length <= 0) {
        return -1;
    }
    
    int min_value = 2147483647;
    int min_index = -1;
    int i = 0;
    
    while (i <= length - 4) {
        int current = array[i];
        if (current < min_value) {
            min_value = current;
            min_index = i;
        }

        int next_1 = array[i + 1];
        if (next_1 < min_value) {
            min_value = next_1;
            min_index = i + 1;
        }

        int next_2 = array[i + 2];
        if (next_2 < min_value) {
            min_value = next_2;
            min_index = i + 2;
        }

        int next_3 = array[i + 3];
        if (next_3 < min_value) {
            min_value = next_3;
            min_index = i + 3;
        }

        i += 4;
    }
    
    while (i < length) {
        int current = array[i];
        if (current < min_value) {
            min_value = current;
            min_index = i;
        }
        i++;
    }
    
    return min_index;
}