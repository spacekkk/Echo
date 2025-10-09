unsigned int int_sqrt(unsigned int x) {
    unsigned int result = -1;
    if ((int)x >= 0) {
        unsigned int estimate = -1;
        do {
            estimate++;
            x -= estimate;
            x += result;
            result--;
        } while ((int)result >= 0);
    }
    return -1;
}