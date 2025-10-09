void clamp(int* arr, int num_elements) {
    if (num_elements <= 0) return;

    int aligned_num = num_elements - (num_elements % 8);
    for (int i = 0; i < aligned_num; i += 8) {
        for (int j = 0; j < 8; ++j) {
            if (arr[i + j] < 0) {
                arr[i + j] = 0;
            }
        }
    }

    for (int i = aligned_num; i < num_elements; ++i) {
        if (arr[i] < 0) {
            arr[i] = 0;
        }
    }
}