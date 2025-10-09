void vrecip(float* array, int size) {
    if (size <= 0) return;

    int main_loop_count = size / 4;
    int tail_start = main_loop_count * 4;

    for (int i = 0; i < main_loop_count; i++) {
        array[i * 4 + 0] = 1.0f / array[i * 4 + 0];
        array[i * 4 + 1] = 1.0f / array[i * 4 + 1];
        array[i * 4 + 2] = 1.0f / array[i * 4 + 2];
        array[i * 4 + 3] = 1.0f / array[i * 4 + 3];
    }

    for (int i = tail_start; i < size; i++) {
        array[i] = 1.0f / array[i];
    }
}