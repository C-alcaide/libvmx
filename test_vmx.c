#include <stdio.h>
#include "src/vmxcodec.h"

int main() {
    VMX_SIZE dim = {1920, 1080};
    VMX_INSTANCE* vmx = VMX_Create(dim, VMX_PROFILE_DEFAULT, VMX_COLORSPACE_BT709);
    if (!vmx) {
        printf("Failed to create VMX instance\n");
        return 1;
    }
    printf("VMX instance created successfully\n");

    int threads = VMX_GetThreads(vmx);
    printf("Threads: %d\n", threads);

    VMX_Destroy(vmx);
    printf("VMX instance destroyed\n");
    return 0;
}
