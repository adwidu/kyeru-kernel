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