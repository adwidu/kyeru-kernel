#include <kernel/core/deviceRecon/kBus/kBus.h>


#include <kernel/drivers/buses/pci/pci.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>

void kBus_init() {
    kLog("[KBUS] Initializing BUS Drivers!");
    pciBus_init();
}