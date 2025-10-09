void vneg(int *array, int length) {
    if (length <= 0) return;

    int full_chunks = length / 8;
    int remaining = length % 8;

    for (int i = 0; i < full_chunks; i++) {
        for (int j = 0; j < 8; j++) {
            array[i * 8 + j] = -array[i * 8 + j];
        }
    }

    for (int i = full_chunks * 8; i < full_chunks * 8 + remaining; i++) {
        array[i] = -array[i];
    }
}