#include <stddef.h>

void* mem_move(void* dst, const void* src, size_t n) {
    unsigned char* dstByte = (unsigned char*)dst;
    const unsigned char* srcByte = (const unsigned char*)src;

    if (srcByte < dstByte && dstByte < srcByte + n) {
        dstByte += n;
        srcByte += n;

        while (n--) {
            *--dstByte = *--srcByte;
        }
    } else {
        while (n--) {
            *dstByte++ = *srcByte++;
        }
    }
    
    return dst;
}