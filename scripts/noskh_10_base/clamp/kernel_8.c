void clamp(int *data, int size) {
    if (size <= 0) return;

    int aligned_size = size & ~7;
    int block_size = (size < 8) ? 0 : (aligned_size & ~7);
    int step = 0;
    
    while (step < block_size) {
        for (int i = 0; i < 8; i++) {
            if (data[step + i] < 0) {
                data[step + i] = 0;
            }
        }
        step += 8;
    }

    while (step < size) {
        if (data[step] < 0) {
            data[step] = 0;
        }
        step++;
    }
}