#ifndef PCIBUS_H
#define PCIBUS_H

void pciBus_init();
uint32_t pciBus_readConfig(uint8_t, uint8_t, uint8_t, uint8_t);
void pciBus_checkAllBuses();

void pciBus_checkBus(uint8_t);
uint16_t pciBus_checkDeviceID(uint8_t, uint8_t, uint8_t);
uint16_t pciBus_checkVendorID(uint8_t, uint8_t, uint8_t);
void pciBus_checkDevice(uint8_t, uint8_t);
void pciBus_checkDeviceFunction(uint8_t, uint8_t, uint8_t);
uint8_t pciBus_checkDeviceHeaderType(uint8_t, uint8_t, uint8_t);
uint8_t pciBus_checkSubClassID(uint8_t, uint8_t, uint8_t);
uint8_t pciBus_checkClassID(uint8_t, uint8_t, uint8_t);
uint8_t pciBus_checkProgIF(uint8_t, uint8_t, uint8_t);
#endif