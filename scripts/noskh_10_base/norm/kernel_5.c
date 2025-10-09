void norm(float* array, float* result, int size) {
    if (size <= 0) return;

    float sum = 0;
    for (int i = 0; i < size; ++i) {
        sum += array[i];
    }

    if (sum <= 0) return;

    float inv_sum = 1.0f / sum;

    for (int i = 0; i < size; ++i) {
        result[i] = array[i] * inv_sum;
    }
}