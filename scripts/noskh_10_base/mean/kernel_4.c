float mean(float *array, int size) {
    if (size <= 0) {
        return 0.0f;
    }

    float sum = 0.0f;
    int i = 0;

    for (; i <= size - 8; i += 8) {
        sum += array[i];
        sum += array[i + 1];
        sum += array[i + 2];
        sum += array[i + 3];
        sum += array[i + 4];
        sum += array[i + 5];
        sum += array[i + 6];
        sum += array[i + 7];
    }
    
    for (; i < size; i++) {
        sum += array[i];
    }

    return sum / (float)size;
}