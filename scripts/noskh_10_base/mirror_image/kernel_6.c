int mirror_image(int* p1, int* p2, int size) {
    if (size <= 0) return 1;
    int mirror_index = 0;
    int result = 1;
    int limit = size;

    if (size >= 8) {
        limit -= limit % 8;
    }

    for (int i = 0; i < limit; i += 8) {
        for (int j = 0; j < 8; j++) {
            if (p1[i + j] != p2[size - i - j - 1]) {
                result = 0;
                break;
            }
        }
    }

    for (; mirror_index < limit; mirror_index++) {
        if (p1[mirror_index] != p2[size - mirror_index - 1]) {
            result = 0;
            break;
        }
    }

    return result;
}