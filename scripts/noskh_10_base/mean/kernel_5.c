float mean(int *array, int size) {
    if (size <= 0) {
        return 0.0f;
    }
    
    int quotient = size / 8;
    int remainder = size % 8;
    
    float sum = 0.0f;
    
    int i = 0;
    while (quotient--) {
        sum += array[i] + array[i+1] + array[i+2] + array[i+3]
             + array[i+4] + array[i+5] + array[i+6] + array[i+7];
        i += 8;
    }
    
    while (remainder--) {
        sum += array[i++];
    }
    
    return sum / (float)size;
}