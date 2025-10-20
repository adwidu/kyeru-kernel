# Boot Process

## Overview

The kernel has a **strict and well-defined boot sequence** that should not be modified unless absolutely necessary.

---

## Boot Flow

1. **External Bootloader**
   - The system starts from an external bootloader (e.g. GRUB).

2. **Internal Prekernel and Bootstrapper**
   - **Entry Point:** `boot/grub/grubentry.asm`  
     - Sets up a temporary stack for kernel entry.  
     - Jumps to the C prekernel entry point.  

   - **Prekernel Entry:** `boot/bootstrap/boot_init.c`  
     - Initializes the temporary **GDT** (`boot/bootstrap/descriptor_tables/gdt/gdt.c`).  
     - Performs **system RAM detection**.  
     - Initializes the **virtual memory environment** (`boot/init/mem/b_mem.c`).  
     - Verifies that `kMain` exists and is callable.  
       - If valid, jumps to `kMain()`.  
       - Otherwise, halts the system.  

3. **Kernel Entry**
   - **Main Function:** `kMain()` — defined in `kernel/kernelMain.c`  
     - Initializes the **GDT** (`kernel/descriptor_tables/gdt/gdt.c`).  
     - Initializes the **IDT** (`kernel/descriptor_tables/idt/idt.c`).  
     - Initializes the **VFS** (`kernel/drivers/abstract/filesys/vfs/vfs.c`).  

---

> **Note:** The kernel is still under development. Further initialization steps (e.g., scheduler, drivers, system services) are pending implementation.
