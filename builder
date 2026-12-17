#!/bin/bash

# KYERU KERNEL BUILD SYSTEM
# SPDX-FileCopyrightText: 2026 Adwidu
# SPDX-License-Identifier: GPL-2.0-only
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, version 2 of the License.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/old-licenses/gpl-2.0.html>.

OSNAME="Kyeru"
OSVERSION="0.0.0a-KBUS+PCIEnumLog+rename"

DefaultTargets=(compile)

SymDir=./sym
SrcDir=./src
BuildDir=./build
ISOdir=iso
VMName=testOS

DEBUG=1
DEBUG_LEVEL=0
DEBUG_WAIT=0xFFFFFFFF

HANG_ON_EXCEPTION=1


DATE=$(date +%Y-%m-%d)
OSVERSION="${OSVERSION}~${DATE}"
set -euo pipefail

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
                -include ./src/kernel/common/includes.h
                -DOSNAME=\"${OSNAME}\"
                -DOSVERSION=\"${OSVERSION}\"
                -DHANG_ON_EXCEPTION
                -DDEBUG_LEVEL=${DEBUG_LEVEL}
                -DDEBUGWAIT=${DEBUG_WAIT}
)
if [[ $DEBUG -ge 1 ]] ; then
    CFlags+=(-DDEBUG)
fi
if [[ $HANG_ON_EXCEPTION -ge 1 ]] ; then
    CFlags+=(-DHANG_ON_EXCEPTION)
fi
# Targets array
targets=(
    "run"
    "clean"
    "softclean"
    "compileCFiles"
    "compileASMFiles"
    "link"
    "disassembly"
    "compile"
    "srctree"
    "buildtree"
    "verifyDependencies"
    "initialize"
)

dependencies=(
    genisoimage
    gcc
    ld
    nasm
    objdump
    readelf
    virtualboxvm
)

function verifyDependencies {
    for _dep in ${dependencies[@]}
    do
        if command -v ${_dep} &> /dev/null; then
            echo "\"${_dep}\" found!" 
        else
            echo "\"${_dep}\" missing -- install \"${_dep}\"" 
        fi

    done

}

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
    virtualboxvm --startvm ${VMName} 
}

function clean {
    echo "Cleaning previous build files"
    # Check if BuildDir is empty or accidentally set to src/ or /
    if [[ -z "${BuildDir}" || "${BuildDir}" == "${SrcDir}" || "${BuildDir}" == "/" ]]; then
        echo "ERROR: BuildDir ($BuildDir) is unsafe! Refusing to clean."
        exit 1
    fi
    rm -rf ${BuildDir}/*
}
function softclean {
    
    echo  "cleaning unused object files"
    files=$(bash -c "find ${BuildDir}/ -type f -not -path '*/\.*' | sed 's/^\.\/build\///g' | sort")
    for _file in ${files}
    do
        if [[ ! -f "${SrcDir}/${_file%.o}" ]]; then
            echo  "removing \"${BuildDir}/${_file}\" | \"${SrcDir}/${_file%.o}\" moved or deleted"
            rm ${BuildDir}/${_file}
        fi
    done
    echo  "cleaning dead build directories"
    find "${BuildDir}" -type d -empty -delete
}
function compileCFiles {
    
    echo "Compiling C"
    files=$(bash -c "find ${SrcDir}/ -type f -not -path '*/\.*' | sed 's/^\.\/src\///g' | sort | grep '\.c'")
    for _file in ${files}
    do
        mkdir -p "${BuildDir}/$(dirname "$_file")"
        if [[ ! -f "${BuildDir}/${_file}.o" || "${SrcDir}/$_file" -nt "${BuildDir}/${_file}.o" ]]; then
            echo "${SrcDir}/$_file > ${BuildDir}/${_file}.o"
            gcc ${CFlags[@]} -DOSBUILDDATE=\"${DATE}\" "${SrcDir}/$_file" -o "${BuildDir}/${_file}.o"
        fi
    done

    files=$(bash -c "find ${SrcDir}/ -type f -not -path '*/\.*' | sed 's/^\.\/src\///g' | sort | grep '\.h'")
    for _file in ${files}
    do
        mkdir -p "${BuildDir}/$(dirname "$_file")"
        if [[ ! -f "${BuildDir}/${_file%.h}.c.o" || "${SrcDir}/${_file%.h}.c" -nt "${BuildDir}/${_file%.h}.c.o" ]]; then
            if [[ -f "${SrcDir}/${_file%.h}.c" ]]; then
                echo "${SrcDir}/$_file > ${BuildDir}/${_file%.h}.c.o"
                gcc ${CFlags[@]} "${SrcDir}/${_file%.h}.c" -o "${BuildDir}/${_file%.h}.c.o"
            fi
        fi
    done
    echo "Compiled C"

}
function compileASMFiles {
    
    echo "Compiling ASM"
    files=$(bash -c "find ${SrcDir} -type f -not -path '*/\.*' | sed 's/^\.\/src\///g' | sort | grep '\.asm'")
    for _file in ${files}
    do
        mkdir -p "${BuildDir}/$(dirname "$_file")"
        if [[ ! -f "${BuildDir}/${_file}.o" || "${SrcDir}/$_file" -nt "${BuildDir}/${_file}.o" ]]; then
            echo "${SrcDir}/$_file > ${BuildDir}/${_file}.o"
            nasm ${SrcDir}/$_file -f elf32 -o ${BuildDir}/${_file}.o
        fi
    done
    echo "Compiled ASM"

}

function link {
    
    relative_files=$(bash -c "find ${BuildDir} -type f -not -path '*/\.*' | sed 's/^\.\/build\///g' | sort | grep '\.o'")
    obj_files=() 
    for _file in ${relative_files}
    do
        obj_files+=(${BuildDir}/$_file)
    done
    ld -T linkerfile.ld -melf_i386 -o ${ISOdir}/boot/kernel.elf     ${obj_files[@]}
}
function initialize {
    
    mkdir -p ${SymDir}/sections
    mkdir -p ${BuildDir}
}
function disassembly {

    echo "Making disassembly files"

    if [[ ! -f  "${SymDir}" ]]; then
        rm -f ${SymDir}/disassembly.s ${SymDir}/symbolsMap.txt  ${SymDir}/sectionsMap.txt 
    else
        mkdir "${SymDir}"
    fi
    if [[ ! -f  "${SymDir}/sections" ]]; then
        rm -f ${SymDir}/sections/** 
    else
        mkdir "${SymDir}/sections/"
    fi

    objdump -M intel -D ${ISOdir}/boot/kernel.elf >> ${SymDir}/disassembly.s
    objdump -h  ${ISOdir}/boot/kernel.elf >> ${SymDir}/sectionsMap.txt
    readelf -Ws  ${ISOdir}/boot/kernel.elf >> ${SymDir}/symbolsMap.txt

    objdump -s -j .boot ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/boot.dump || true
    objdump -s -j .b_rodata ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/b_rodata.dump || true
    objdump -s -j .b_data ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/b_data.dump || true
    objdump -s -j .b_bss ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/b_bss.dump || true

    objdump -s -j .text ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/text.dump || true
    objdump -s -j .rodata ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/rodata.dump || true
    objdump -s -j .data ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/data.dump || true
    objdump -s -j .bss ${ISOdir}/boot/kernel.elf >> ${SymDir}/sections/bss.dump || true

}

function srctree {
    find ${SrcDir} -type f -not -path '*/\.*' | sed 's/^\.\/src\///g' | sort
}

function buildtree {
    find ${BuildDir} -type f -not -path '*/\.*' | sed 's/^\.\/build\///g' | sort
}
function compile {


    echo "Building:"
    echo "        DEBUG = ${DEBUG}"
    echo "        DEBUG LEVEL = ${DEBUG_LEVEL}"
    echo "        DEBUG BUSY WAIT LOOP TIME = ${DEBUG_WAIT}"
    echo "        DATE = ${DATE}"
    echo ${DATE} > ./build/.options

    

    verifyDependencies
    softclean
    compileCFiles
    compileASMFiles
    link
    disassembly
    run
    
}
initialize

if [ $# -eq 0 ]; then
    if [[ "${DATE}" != "$(cat build/.options)" ]]; then
        echo ${DATE} > ./build/.options
        echo "Date changed!! (${DATE} > $(cat build/.options))"

        clean
        compile
    else

        for arg in "${DefaultTargets[@]}"; do
            echo "Selected target: ${arg}"

            if [[ " ${targets[*]} " =~ " ${arg} " ]]; then
                ${arg}
            else
                echo "Unknown target"
                exit 1
            fi
        done
    fi
else 
    for arg in "${@}"; do
        echo "Selected target: ${arg}"

        if [[ " ${targets[*]} " =~ " ${arg} " ]]; then
            ${arg}
        else
            echo "Unknown target"
            exit 1
        fi
    done
fi
