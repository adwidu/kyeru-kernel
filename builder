#!/bin/bash
set -euo pipefail

# Define OS name and version
# Read docs
OSNAME="adwiduOS"
OSVERSION="0.0.0a-REFACTOR+builderScript+gitignore+ISOdir~git20260113"


# Put GCC flags inside a variable
CFlags=(-c
                -m32
                -nostdlib
                -nostdinc
                
                -fno-builtin
                -fno-stack-protector
                -fno-pic
                -fno-pie
                
                -nostartfiles
                -nodefaultlibs
                
                -msoft-float
                -mno-sse
                -mno-sse2
                -mno-mmx
                
                -Wdiv-by-zero
                -Wno-pointer-to-int-cast
                -Waddress-of-packed-member
                
                -I./src/
                -include ./src/kernel/common/flags.h
                -include ./src/kernel/common/asm_wrap/asm_int.h
                -include ./src/kernel/common/asm_wrap/asm_hlt.h
                -include ./src/kernel/common/asm_wrap/asm_interrupts.h
                -include ./src/kernel/common/defines.h
                -DOSNAME=\"${OSNAME}\"
                -DOSVERSION=\"${OSVERSION}\"
                -DHANG_ON_EXCEPTION
)

# Targets array
targets=(
    "run"
    "compile"
    "clean"
    "disassembly"
    "seeCFlags"
)

function run  {
    # Create iso image
    genisoimage -R                                 \
        -b boot/grub/stage2_eltorito \
        -no-emul-boot                           \
        -boot-load-size 4                       \
        -A os                                            \
        -input-charset utf8                   \
        -quiet                                          \
        -boot-info-table                         \
        -o os.iso                                      \
        iso
        
    # Launch VirtualBox virtual machine with name "testOS"
    VBoxManage startvm testOS
}

function clean {
    echo "Cleaning previous build files"
    rm -rf build/*
    mkdir -p build/{boot,drivers,stdlib,core,test}

}

function compile {
    
    echo "Building $OSNAME kernel"

    # Compile pre paging kernel (PREKERNEL)
    nasm src/kernel/boot/grub/grub_entry.asm -f elf32 -o build/boot/boot.o 
    nasm src/kernel/boot/grub/multiboot_head.asm -f elf32 -o build/boot/multiboot_head.o 

    gcc "${CFlags[@]}" src/kernel/boot/bootstrap/boot_init.c -o build/boot/b_init.o
    gcc "${CFlags[@]}" src/kernel/boot/bootstrap/cpuio.c -o build/boot/b_cpuio.o
    gcc "${CFlags[@]}" src/kernel/boot/init/mem/b_mem.c -o build/boot/b_mem.o

    gcc "${CFlags[@]}" src/kernel/boot/bootstrap/gdt/gdt.c -o build/boot/b_gdt.o

    nasm src/kernel/boot/bootstrap/gdt/gdt.asm  -f elf32 -o build/boot/_b_gdt.o 
    nasm src/kernel/boot/init/mem/page_init.asm  -f elf32 -o build/boot/_b_page_init.o

    gcc "${CFlags[@]}" src/kernel/boot/boot_drivers/vga_text/vga_text.c -o build/boot/b_vga_text_driver.o
    gcc "${CFlags[@]}" src/kernel/boot/boot_drivers/memUsage/kstdmem.c -o build/boot/b_kstdmem.o
    gcc "${CFlags[@]}" src/kernel/boot/boot_drivers/memUsage/kstring.c -o build/boot/b_kstring.o

    # Kernel
    gcc "${CFlags[@]}" src/kernel/kernelMain.c -o build/kernelMain.o
    gcc "${CFlags[@]}" src/kernel/cpuio.c -o build/cpuio.o

    gcc "${CFlags[@]}" src/kernel/core/sched/sched.c -o build/core/sched.o
    gcc "${CFlags[@]}" src/testTasks/tasks.c -o build/test/tasks.o

    # IDT / GDT / Interrupt handlers
    gcc "${CFlags[@]}" src/kernel/descriptor_tables/gdt/gdt.c -o build/gdt.o
    gcc "${CFlags[@]}" src/kernel/descriptor_tables/idt/idt.c -o build/idt.o
    gcc "${CFlags[@]}" src/kernel/core/int_handle/int_handle.c -o build/int_handle.o
    nasm src/kernel/descriptor_tables/gdt/gdt.asm  -f elf32 -o build/_gdt.o 
    nasm src/kernel/descriptor_tables/idt/idt.asm  -f elf32 -o build/_idt.o 
    nasm src/kernel/core/int_handle/int_handle.asm  -f elf32 -o build/_int_handle.o 

    # Kernel Memory handlers
    gcc "${CFlags[@]}" src/kernel/boot/init/mem/mem.c -o build/mem.o
    gcc "${CFlags[@]}" src/kernel/core/mem/kstdmem.c -o build/kstdmem.o
    gcc "${CFlags[@]}" src/kernel/core/mem/kstring.c -o build/kstring.o

    # Drivers
    gcc "${CFlags[@]}" src/kernel/drivers/direct/vga_text/vga_text.c -o build/drivers/vga_text.o
    gcc "${CFlags[@]}" src/kernel/drivers/direct/sysclock/sysclock.c -o build/drivers/sysclock.o
    gcc "${CFlags[@]}" src/kernel/drivers/direct/pit/pit.c -o build/drivers/pit.o
    gcc "${CFlags[@]}" src/kernel/drivers/abstract/tty/tty.c -o build/drivers/tty.o

    # Link kernel
    ld -T linkerfile.ld -melf_i386 -o iso/boot/kernel.elf     build/boot/multiboot_head.o \
                                                                                                build/boot/boot.o \
                                                                                                build/boot/b_init.o \
                                                                                                build/boot/b_mem.o \
                                                                                                build/boot/b_cpuio.o \
                                                                                                build/boot/_b_page_init.o \
                                                                                                build/boot/b_vga_text_driver.o \
                                                                                                build/boot/b_kstring.o \
                                                                                                build/boot/b_kstdmem.o \
                                                                                                build/boot/b_gdt.o \
                                                                                                build/boot/_b_gdt.o \
                                                                                                \
                                                                                                build/kernelMain.o\
                                                                                                build/cpuio.o\
                                                                                                build/gdt.o\
                                                                                                build/_gdt.o\
                                                                                                build/idt.o\
                                                                                                build/_idt.o\
                                                                                                build/int_handle.o\
                                                                                                build/_int_handle.o\
                                                                                                \
                                                                                                build/core/sched.o\
                                                                                                \
                                                                                                build/mem.o\
                                                                                                build/kstdmem.o\
                                                                                                build/kstring.o\
                                                                                                \
                                                                                                build/drivers/vga_text.o\
                                                                                                build/drivers/sysclock.o\
                                                                                                build/drivers/pit.o\
                                                                                                build/drivers/tty.o\
                                                                                                \
                                                                                                build/test/tasks.o
}

function disassembly {
    echo "Making disassembly files"
    rm -f disassembly.s symbols.txt                   

    objdump -M intel -D iso/boot/kernel.elf >> disassembly.s
    readelf -Ws  iso/boot/kernel.elf >> symbols.txt
}

function seeCFlags {
    echo "${CFlags[@]}"
}
if [ $# -eq 0 ]; then
    clean
    compile
    disassembly
    run
else 
    if [[ " ${targets[*]} " =~ " ${1} " ]]; then
        ${1}
    else
        echo "Unknown target"
    fi
fi

