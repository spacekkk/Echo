#include <stddef.h>

void* mem_chr(const void* buf, int c, size_t count) {
    const unsigned char* p = (const unsigned char*)buf;
    unsigned char ch = (unsigned char)c;
    while (count--) {
        if (*p == ch) {
            return (void*)p;
        }
        p++;
    }
    return NULL;
}