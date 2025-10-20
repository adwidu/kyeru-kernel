#!/usr/bin/zsh

# Define OS name and version
# Read docs
OSNAME="CustomOS"
OSVERSION="0.0.0a-DEV-pregit+kernel+boot~git"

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
    CFlags=(-m32 -nostdlib -nostdinc -fno-builtin -fno-stack-protector -nostartfiles -nodefaultlibs -c -Wdiv-by-zero -Wno-pointer-to-int-cast -fno-pic -fno-pie \
                    -I./src/\
                    -include ./src/kernel/common/flags.h\
                    -include ./src/kernel/common/asm_wrap/asm_int.h\
                    -include ./src/kernel/common/asm_wrap/asm_hlt.h\
                    -include ./src/kernel/common/defines.h\
                    -DOSNAME=\"$OSNAME\" \
                    -DOSVERSION=\"$OSVERSION\")

    stdlib=("build/stdlib/printf.o"\
                 "build/stdlib/clrscr.o"\
                 "build/stdlib/scanf.o"\
                 "build/stdlib/dev.o")
    
    if [[ $1 != "programs" ]] then

        echo "Building $OSNAME kernel"

        # Compile pre paging kernel (PREKERNEL)
        nasm src/kernel/boot/grub/grub_entry.asm -f elf32 -o build/boot/boot.o 
        nasm src/kernel/boot/grub/multiboot_head.asm -f elf32 -o build/boot/multiboot_head.o 

        gcc $CFlags src/kernel/boot/bootstrap/boot_init.c -o build/boot/b_init.o
        gcc $CFlags src/kernel/boot/bootstrap/cpuio.c -o build/boot/b_cpuio.o
        gcc $CFlags src/kernel/boot/init/mem/b_mem.c -o build/boot/b_mem.o
        
        gcc $CFlags src/kernel/boot/bootstrap/descriptor_tables/gdt/gdt.c -o build/boot/b_gdt.o

        nasm src/kernel/boot/bootstrap/descriptor_tables/gdt/gdt.asm  -f elf32 -o build/boot/_b_gdt.o 
        nasm src/kernel/boot/init/mem/page_init.asm  -f elf32 -o build/boot/_b_page_init.o

                                                                                                    

        gcc $CFlags src/kernel/boot/bootstrap/int_handle/int_handle.c -o build/boot/b_int_handle.o
        nasm src/kernel/boot/bootstrap/int_handle/int_handle.asm  -f elf32 -o build/boot/_b_int_handle.o 


        gcc $CFlags src/kernel/boot/boot_drivers/vga_text/vga_text.c -o build/boot/b_vga_text_driver.o
        gcc $CFlags src/kernel/boot/boot_drivers/memUsage/kstdmem.c -o build/boot/b_kstdmem.o
        gcc $CFlags src/kernel/boot/boot_drivers/memUsage/kstring.c -o build/boot/b_kstring.o


        # Kernel
        gcc $CFlags src/kernel/kernelMain.c -o build/kernelMain.o
        gcc $CFlags src/kernel/cpuio.c -o build/cpuio.o

        # IDT / GDT / Interrupt handlers
        gcc $CFlags src/kernel/descriptor_tables/gdt/gdt.c -o build/gdt.o
        gcc $CFlags src/kernel/descriptor_tables/idt/idt.c -o build/idt.o
        gcc $CFlags src/kernel/descriptor_tables/int_handle/int_handle.c -o build/int_handle.o
        nasm src/kernel/descriptor_tables/gdt/gdt.asm  -f elf32 -o build/_gdt.o 
        nasm src/kernel/descriptor_tables/idt/idt.asm  -f elf32 -o build/_idt.o 
        nasm src/kernel/descriptor_tables/int_handle/int_handle.asm  -f elf32 -o build/_int_handle.o 

        # Kernel Memory handlers
        gcc $CFlags src/kernel/boot/init/mem/mem.c -o build/mem.o
        gcc $CFlags src/kernel/mem/kstdmem.c -o build/kstdmem.o
        gcc $CFlags src/kernel/mem/kstring.c -o build/kstring.o

        # Filesystem
        gcc $CFlags src/kernel/drivers/abstract/filesys/vfs/vfs.c -o build/vfs.o
        
        # Drivers
        gcc $CFlags src/kernel/drivers/direct/vga_text/vga_text.c -o build/drivers/vga_text.o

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
                                                                                                    build/boot/b_int_handle.o \
                                                                                                    build/boot/_b_int_handle.o \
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
                                                                                                    build/vfs.o\
                                                                                                    build/mem.o\
                                                                                                    build/kstdmem.o\
                                                                                                    build/kstring.o\
                                                                                                    \
                                                                                                    build/drivers/vga_text.o\




                                                                                                    
                                                                                                    
                                                                                                    
    fi
    if [[ $1 == "kernelOnly" ]] then
        genIso
    fi
    # Compile standard library 
    echo "Compiling standard library"

    gcc $CFlags --shared -fPIC src/lib/printf.c -o build/stdlib/printf.o
    gcc $CFlags --shared -fPIC src/lib/scanf.c -o build/stdlib/scanf.o
    gcc $CFlags --shared -fPIC src/lib/clrscr.c -o build/stdlib/clrscr.o
    gcc $CFlags --shared -fPIC src/lib/dev.c -o build/stdlib/dev.o

    # Compile external programs
    echo "Compiling external programs"


#    objcopy -v -O binary iso/programs/boot.elf iso/programs/boot
#    rm iso/programs/boot.elf                              

    rm disassembly.s                              
    rm symbols.txt                         

    objdump -M intel -D iso/boot/kernel.elf >> disassembly.s
    readelf -Ws  iso/boot/kernel.elf >> symbols.txt
    genIso
    
fi
