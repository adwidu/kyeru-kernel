/*
 * SPDX-FileCopyrightText: 2026 Adwidu
 * SPDX-License-Identifier: GPL-2.0-only
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, version 2 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <https://www.gnu.org/licenses/>.
 */

#include <kernel/drivers/buses/pci/pci.h>
#include <kernel/drivers/abstract/kLogger/kLogger.h>

#include <kernel/cpuio.h>

#define CONFIG_ADDR 0xCF8
#define CONFIG_DATA 0xCFC

void pciBus_init() {
    pciBus_checkAllBuses();
}

uint32_t pciBus_readConfig(uint8_t bus, uint8_t slot, uint8_t function, uint8_t offset) {
    uint32_t addr = (((uint32_t)bus << 16) | ((uint32_t)slot << 11) | ((uint32_t)function << 8) | ((uint32_t)offset & 0xFC)) | (1u << 31);
    outd(CONFIG_ADDR, addr);
    return (ind(CONFIG_DATA) >> ((offset & 0b11) * 8));
}

void pciBus_checkAllBuses() {
    
    uint8_t function;
    uint8_t bus;

    uint32_t headerType = pciBus_checkDeviceHeaderType(0, 0, 0);
    if ((headerType & 0x80) == 0) {
        pciBus_checkBus(0);
    } else {
        for (function = 0; function < 8; function++) {
            if (pciBus_checkVendorID(0, 0, function) == 0xFFFF) break;
            bus = function;
            pciBus_checkBus(bus);
        }
    }
}

void pciBus_checkBus(uint8_t bus) {
    uint8_t device;

    for (device = 0; device < 32; device++) {
        pciBus_checkDevice(bus, device);
    }
}
 
uint16_t pciBus_checkVendorID(uint8_t bus, uint8_t slot, uint8_t function) {
    uint16_t vendor, device;
    if ((vendor = pciBus_readConfig(bus, slot, function, 0)) != 0xFFFF) {
       device = pciBus_readConfig(bus, slot, function, 2);
    } 
    return (vendor);
}

uint16_t pciBus_checkDeviceID(uint8_t bus, uint8_t slot, uint8_t function) {
    uint16_t vendor, device;
    if ((vendor = pciBus_readConfig(bus, slot, function, 0)) != 0xFFFF) {
       device = pciBus_readConfig(bus, slot, function, 2);
    } 
    return (device);
}

void pciBus_checkDevice(uint8_t bus, uint8_t device) {
    uint8_t function = 0;
    
    uint16_t vendorID = pciBus_checkVendorID(bus, device, function);
    uint16_t deviceID = pciBus_checkDeviceID(bus, device, function);
    uint16_t classID = pciBus_checkClassID(bus, device, function);
    uint16_t subClassID = pciBus_checkSubClassID(bus, device, function);
    uint16_t progIF = pciBus_checkProgIF(bus, device, function);
    if (vendorID == 0xFFFF) return; // Device doesn't exist
    pciBus_checkDeviceFunction(bus, device, function);
    uint8_t headerType = pciBus_checkDeviceHeaderType(bus, device, function);
    
    kLog("[PCI] Device Found! %x:%x.%x, ClassType = %x:%x.%x", vendorID, deviceID, function, classID, subClassID, progIF);
    if( (headerType & 0x80) != 0) {
        // It's a multi-function device, so check remaining functions
        for (function = 1; function < 8; function++) {
            if (pciBus_checkVendorID(bus, device, function) != 0xFFFF) {
                pciBus_checkDeviceFunction(bus, device, function);
                kLog("[PCI] Device Found! %x:%x.%x, ClassType = %x:%x.%x", vendorID, deviceID, function, classID, subClassID, progIF);

            }
        }
    }
}

void pciBus_checkDeviceFunction(uint8_t bus, uint8_t device, uint8_t function) {

}

uint8_t pciBus_checkDeviceHeaderType(uint8_t bus, uint8_t device, uint8_t function) {
    return (pciBus_readConfig(bus,device,function,0xC) >> 16) & 0xFF;
}
uint8_t pciBus_checkSubClassID(uint8_t bus, uint8_t device, uint8_t function) {
    return (pciBus_readConfig(bus,device,function,0x8) >> 16) & 0xFF;
}
uint8_t pciBus_checkClassID(uint8_t bus, uint8_t device, uint8_t function) {
    return (pciBus_readConfig(bus,device,function,0x8) >> 24) & 0xFF;
}
uint8_t pciBus_checkProgIF(uint8_t bus, uint8_t device, uint8_t function) {
    return (pciBus_readConfig(bus,device,function,0x8) >> 8) & 0xFF;
}