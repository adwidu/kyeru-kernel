# Kyeru

![Status: Under development](https://img.shields.io/badge/status-under%20development-blue)
![Architecture: x86 32-bit](https://img.shields.io/badge/architecture-x86%2032--bit-lightgrey)
![Languages: C and NASM](https://img.shields.io/badge/languages-C%20%7C%20NASM-00599C)
![Boot: GRUB and Multiboot](https://img.shields.io/badge/boot-GRUB%20%7C%20Multiboot-orange)

Kyeru is an experimental operating system under active development. Its custom
32-bit x86 kernel is written in C and NASM, with the long-term goal of becoming
a complete, independent operating system for the x86 architecture.

> **Development status:** Kyeru is not yet a general-purpose operating system.
> Subsystems may be incomplete, unstable, or changed without notice.
> PCI support is still very early and is the current focus of development.

## Current boot flow

The kernel currently initializes these stages in order:

1. GRUB loads the kernel through the Multiboot interface.
2. Early boot code enables paging and transitions to the higher half.
3. The kernel initializes memory management and its heap.
4. The GDT and IDT are installed.
5. Kernel logging, device discovery, and the virtual filesystem are initialized.
6. The system clock, scheduler, and initial processes are created.
7. The worker process initializes the PS/2 controller, VGA text console, TTY,
   and the `ECHOTEST` task.

The source tree contains several subsystems that are still being developed;
their presence does not imply that they are complete or production-ready.

## Requirements

The `builder` script expects the following commands to be available:

- `gcc`
- `ld`
- `nasm`
- `objdump`
- `readelf`
- `genisoimage`
- `virtualboxvm`

To launch the kernel, you also need a registered VirtualBox VM named `testOS`
configured to boot from the generated ISO.

Run the dependency check from the repository root:

```bash
builder verifyDependencies
```

## Build and run

Run all commands from the repository root.

Initialize the build directories:

```bash
builder initialize
```

Compile the kernel, create `os.iso`, and start the `testOS` VM:

```bash
builder compile
```

The `compile` target performs the following steps:

1. Reports required command availability.
2. Removes stale object files.
3. Compiles C and NASM sources.
4. Links `iso/boot/kernel.elf`.
5. Generates disassembly and symbol information.
6. Creates `os.iso`.
7. Starts the `testOS` VirtualBox VM.

Clean the build directory before compiling and launching:

```bash
builder clean compile
```

Rebuild the ISO and launch the VM without recompiling:

```bash
builder run
```

### Other builder targets

| Target | Purpose |
| --- | --- |
| `initialize` | Create the build and symbol directories |
| `compileCFiles` | Compile C sources |
| `compileASMFiles` | Compile NASM sources |
| `link` | Link the kernel ELF image |
| `disassembly` | Generate symbol and disassembly files |
| `softclean` | Remove object files whose source files no longer exist |
| `clean` | Remove non-hidden build artifacts from the build directory |
| `srctree` | List source files |
| `buildtree` | List object files |

## Repository layout

```text
.
├── builder          Build and launch script
├── iso/             GRUB files and the linked kernel image
├── linkerfile.ld    Kernel linker script
├── os.iso           Generated bootable ISO
├── src/             Kernel, library, and test-task sources
├── VM/              VirtualBox VM metadata and disks
└── readme.md        Project documentation
```

## Source layout

```text
src/
├── kernel/
│   ├── boot/       GRUB entry, early initialization, and boot-time drivers
│   ├── common/     Shared headers and assembly helpers
│   ├── core/       Memory, interrupts, scheduling, syscalls, and VFS
│   ├── drivers/    Hardware drivers and abstract device interfaces
│   └── kMain.c     Main kernel initialization
├── lib/            Kernel support library and syscall interface
└── testTasks/      Development test tasks
```

## Build outputs

| Path | Description |
| ----- | ------ |
| `iso/boot/kernel.elf` | Linked kernel image |
| `os.iso` | Bootable ISO image |
| `build/` | Compiled object files |
| `sym/` | Disassembly, symbol, and section information |

## Design goals

Kyeru's kernel code aims to be:

- Maintainable
- Practical
- Scalable
- Legible
- Modular

## Contributing

Contributions are welcome. Keep changes focused, explain their impact, and
include relevant build or boot-testing details.

## License

This project is licensed under the GNU General Public License, version 2 only
(GPL-2.0-only). The full license text is available in [LICENSE](./LICENSE).

Project source, build, and linker files carrying an SPDX license identifier
are intended to be licensed GPL-2.0-only. Third-party components, embedded
files, binaries, and other repository content may have separate licenses;
refer to the applicable notices or provenance for those components.

Unless otherwise stated in a file or accompanying notice, contribution
copyright and licensing terms must be compatible with GPL-2.0-only.
