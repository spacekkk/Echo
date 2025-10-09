float len_sq(const float *array, int size) {
    if (size <= 0)
        return 0.0f;

    int vectorizable_size = size & ~3;
    float result = 0.0f;
    for (int i = 0; i < vectorizable_size; i += 4) {
        result += array[i] * array[i];
        result += array[i + 1] * array[i + 1];
        result += array[i + 2] * array[i + 2];
        result += array[i + 3] * array[i + 3];
    }

    for (int i = vectorizable_size; i < size; ++i) {
        result += array[i] * array[i];
    }

    return result;
}