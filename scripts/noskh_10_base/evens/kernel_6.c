void evens(int *input, int *output, int size) {
    if (size <= 0) return;
    
    int out_index = 0;
    
    for (int i = 0; i < size - 1; i += 2) {
        int first = input[i];
        int second = input[i + 1];
        
        if (first % 2 == 0) {
            output[out_index++] = first;
        }
        
        if (second % 2 == 0) {
            output[out_index++] = second;
        }
    }
    
    if (size % 2 != 0) {
        int last = input[size - 1];
        if (last % 2 == 0) {
            output[out_index++] = last;
        }
    }
}