/* What Blood has no words for: a variable that lasts from one call to the
   next, and the address of some bytes. */

static unsigned long long state;

unsigned long long pmd_kept_state(void) { return state; }

void pmd_keep_state(unsigned long long handle) { state = handle; }

const unsigned char *pmd_address(const unsigned char *bytes, unsigned long len) {
    (void)len;
    return bytes;
}
