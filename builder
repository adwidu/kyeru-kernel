#!/usr/bin/zsh

# Define OS name and version
# Read docs
<<<<<<< HEAD
OSNAME="BeneOS"
OSVERSION="0.0.0a-WIP-scheduler+tty~git20260110a"
=======
OSNAME="adwiduOS"
OSVERSION="0.0.0a-WIP-scheduler+tty~git20260110"
>>>>>>> afc5e3e2923c51b77ecfb70788f990798eb8318f

function genIso  {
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
        virtualboxvm --startvm testOS
    }
if [[ $1 = "run" ]]
then 
    echo RUNNING VM
    virtualboxvm --startvm testOS
else
    # Put GCC flags inside a variable
    CFlags=(-m32 -nostdlib -nostdinc -fno-builtin -fno-stack-protector -nostartfiles -nodefaultlibs -msoft-float -mno-sse -mno-sse2 -mno-mmx -c -Wdiv-by-zero -Wno-pointer-to-int-cast -Waddress-of-packed-member -fno-pic -fno-pie \
                    -I./src/\
                    -include ./src/kernel/common/flags.h\
                    -include ./src/kernel/common/asm_wrap/asm_int.h\
                    -include ./src/kernel/common/asm_wrap/asm_hlt.h\
                    -include ./src/kernel/common/asm_wrap/asm_interrupts.h\
                    -include ./src/kernel/common/defines.h\
                    -DOSNAME=\"$OSNAME\" \
                    -DOSVERSION=\"$OSVERSION\" \
                    -DHANG_ON_EXCEPTION)

    stdlib=("build/stdlib/printf.o"\
                 "build/stdlib/clrscr.o"\
                 "build/stdlib/scanf.o"\
                 "build/stdlib/dev.o")
    
    
    echo "Cleaning previous build files"
    rm -rf build/*
    mkdir -p build/boot
    mkdir build/drivers
    mkdir build/stdlib
    mkdir build/core
    mkdir build/test
    



    echo "Building $OSNAME kernel"

    # Compile pre paging kernel (PREKERNEL)
    nasm src/kernel/boot/grub/grub_entry.asm -f elf32 -o build/boot/boot.o 
    nasm src/kernel/boot/grub/multiboot_head.asm -f elf32 -o build/boot/multiboot_head.o 

    gcc $CFlags src/kernel/boot/bootstrap/boot_init.c -o build/boot/b_init.o
    gcc $CFlags src/kernel/boot/bootstrap/cpuio.c -o build/boot/b_cpuio.o
    gcc $CFlags src/kernel/boot/init/mem/b_mem.c -o build/boot/b_mem.o
        
    gcc $CFlags src/kernel/boot/bootstrap/gdt/gdt.c -o build/boot/b_gdt.o

    nasm src/kernel/boot/bootstrap/gdt/gdt.asm  -f elf32 -o build/boot/_b_gdt.o 
    nasm src/kernel/boot/init/mem/page_init.asm  -f elf32 -o build/boot/_b_page_init.o

    gcc $CFlags src/kernel/boot/boot_drivers/vga_text/vga_text.c -o build/boot/b_vga_text_driver.o
    gcc $CFlags src/kernel/boot/boot_drivers/memUsage/kstdmem.c -o build/boot/b_kstdmem.o
    gcc $CFlags src/kernel/boot/boot_drivers/memUsage/kstring.c -o build/boot/b_kstring.o

    # Kernel
    gcc $CFlags src/kernel/kernelMain.c -o build/kernelMain.o
    gcc $CFlags src/kernel/cpuio.c -o build/cpuio.o

    gcc $CFlags src/kernel/core/sched/sched.c -o build/core/sched.o
    gcc $CFlags src/testTasks/tasks.c -o build/test/tasks.o

    # IDT / GDT / Interrupt handlers
    gcc $CFlags src/kernel/descriptor_tables/gdt/gdt.c -o build/gdt.o
    gcc $CFlags src/kernel/descriptor_tables/idt/idt.c -o build/idt.o
    gcc $CFlags src/kernel/core/int_handle/int_handle.c -o build/int_handle.o
    nasm src/kernel/descriptor_tables/gdt/gdt.asm  -f elf32 -o build/_gdt.o 
    nasm src/kernel/descriptor_tables/idt/idt.asm  -f elf32 -o build/_idt.o 
    nasm src/kernel/core/int_handle/int_handle.asm  -f elf32 -o build/_int_handle.o 

    # Kernel Memory handlers
    gcc $CFlags src/kernel/boot/init/mem/mem.c -o build/mem.o
    gcc $CFlags src/kernel/core/mem/kstdmem.c -o build/kstdmem.o
    gcc $CFlags src/kernel/core/mem/kstring.c -o build/kstring.o

    # Filesystem
    gcc $CFlags src/kernel/drivers/abstract/filesys/vfs/vfs.c -o build/vfs.o
        
    # Drivers
    gcc $CFlags src/kernel/drivers/direct/vga_text/vga_text.c -o build/drivers/vga_text.o
    gcc $CFlags src/kernel/drivers/direct/sysclock/sysclock.c -o build/drivers/sysclock.o
    gcc $CFlags src/kernel/drivers/direct/pit/pit.c -o build/drivers/pit.o
    gcc $CFlags src/kernel/drivers/abstract/tty/tty.c -o build/drivers/tty.o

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
                                                                                                    build/vfs.o\
                                                                                                    build/mem.o\
                                                                                                    build/kstdmem.o\
                                                                                                    build/kstring.o\
                                                                                                    \
                                                                                                    build/drivers/vga_text.o\
                                                                                                    build/drivers/sysclock.o\
                                                                                                    build/drivers/pit.o\
                                                                                                    build/drivers/tty.o\
                                                                                                    \
                                                                                                    build/test/tasks.o\




                                                                                                    
                                                                                                    
                                                                                                    
    # Compile standard library 
    echo "Compiling standard library"

    gcc $CFlags --shared -fPIC src/lib/printf.c -o build/stdlib/printf.o
    gcc $CFlags --shared -fPIC src/lib/scanf.c -o build/stdlib/scanf.o
    gcc $CFlags --shared -fPIC src/lib/clrscr.c -o build/stdlib/clrscr.o
    gcc $CFlags --shared -fPIC src/lib/dev.c -o build/stdlib/dev.o

    rm disassembly.s                              
    rm symbols.txt                         

    objdump -M intel -D iso/boot/kernel.elf >> disassembly.s
    readelf -Ws  iso/boot/kernel.elf >> symbols.txt
    genIso
fi
