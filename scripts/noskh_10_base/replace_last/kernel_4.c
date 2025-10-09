void replace_last(int *array, int length) {
    if (length <= 0) 
        return;

    int last_value = array[length - 1];
    int i = 0;
    
    if (length >= 8) {
        int chunk_size = length / 8 * 8;
        for (i = 0; i < chunk_size; i += 8) {
            for (int j = 0; j < 8; j++)
                array[i + j] = last_value;
        }
    }
    
    while (i < length) {
        array[i++] = last_value;
    }
}