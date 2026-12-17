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

#ifndef SCHED_H
#define SCHED_H


void sched_init();


void sched_add_proc(void*);
size_t sched_hook(void*);




void sched_no_tasks_left_error();

void sched_zombie_catcher();

char* sched_get_current_task_id_name();

int sched_get_current_task_id();

void sched_signal(size_t, uint16_t);
void* sched_get_current_proc();
void sched_dump();
void sched_set_wait_current(void* context, bool(*callback)(void*) );

#endif