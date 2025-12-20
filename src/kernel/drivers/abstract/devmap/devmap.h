#ifndef DEVMAP_H
#define DEVMAP_H

typedef struct devdriver {
    void (*init)(void); // Init function
    void (*hook)(void); // Polled function 
} devdriver_t;

typedef struct device {
    unsigned int device_class; // Magic number to identify the device type
    unsigned int port; // Port number for device communication, if applicable, if not, memory address
    unsigned int flags; // Flags for device configuration
    char name[256]; // Name of the device
    unsigned int major; // Major number for device identification
    unsigned int minor; // Minor number for device identification
    void* metadata; // Pointer to device-specific metadata
    char* devicefile; // Name of the device file
    devdriver_t* driver; // Pointer to device driver structure
} device_t;
#endif