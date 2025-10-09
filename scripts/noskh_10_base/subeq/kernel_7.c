void subeq(int *dst, int *src, unsigned long count) {
    if (count <= 0) return;

    unsigned long i = 0;
    unsigned long remainder = count % 4;
    unsigned long aligned_count = count & ~3;
    
    while (i < remainder) {
        dst[i] -= src[i];
        i++;
    }

    unsigned long segment_count = aligned_count / 16;
    unsigned long segments_seen = 0;

    while (segments_seen < segment_count) {
        for (int j = 0; j < 4; j++) {
            dst[i] -= src[i];
            dst[i + 1] -= src[i + 1];
            dst[i + 2] -= src[i + 2];
            dst[i + 3] -= src[i + 3];
            i += 4;
        }
        segments_seen++;
    }

    if (count > i) {
        for (; i < count; i++) {
            dst[i] -= src[i];
        }
    }
}