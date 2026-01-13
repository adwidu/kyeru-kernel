#ifndef DEVMAP_H
#define DEVMAP_H

typedef struct devdriver {
    void (*init)(void); // Init function
    void (*hook)(void); // Polled function 
} devdriver_t;

typedef struct device {
    size_t device_class; // Magic number to identify the device type
    size_t port; // Port number for device communication, if applicable, if not, memory address
    size_t flags; // Flags for device configuration
    char name[256]; // Name of the device
    size_t major; // Major number for device identification
    size_t minor; // Minor number for device identification
    void* metadata; // Pointer to device-specific metadata
    char* devicefile; // Name of the device file
    devdriver_t* driver; // Pointer to device driver structure
} device_t;
#endif