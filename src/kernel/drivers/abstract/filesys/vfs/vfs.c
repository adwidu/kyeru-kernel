#include <kernel/drivers/abstract/filesys/filesys.h>
#include <kernel/boot/init/mem/mem.h>
#include <kernel/core/mem/kstring.h>
#include <kernel/core/mem/kstdmem.h>
#include <kernel/drivers/direct/vga_text/vga_text.h>


void vfs_init() {
//    vfs_mount("/");
}

path_t* vfs_parse_path (char* path) {

    if (path == NULL) {
        static path_t null_path = {0};
        return &null_path;
    }
    uint32_t path_length = kstrlen(path);

    path_t* p = 0x00000000;
    p = kmalloc(0x1000);

    if(path[0] == '/') {
        p->is_absolute = true;
        path = path+1;
        path_length--;
    }

    char** _paths = kmalloc(0x1000);
    p->part_count = 0;
    p->parts = _paths;
    p->parse_correct = true;
    uint32_t path_char = 0;

    int i = 0;
    while(path_char < path_length  ) {
        char* _path = kmalloc(0x1000);
        
        kmemset(_path, 0, 0x1000);
        int path_part_char = 0;
        i++;

        while(path_char < path_length) {
            if(path[path_char] == '/' || path[path_char] == '\0') {

                if(path_part_char == 2 && _path[0] == '.' && _path[1] == '.') {
                    if(p->part_count == 0) {
                        p->parse_correct = false;
                        break;
                    }
                    path_char++;
                    path_part_char = 0;
                    p->part_count--;
                    kmemset(_path, 0, 0x1000);
                    continue;

                }
                if(path_part_char == 1 && _path[0] == '.') {
                    path_char++;
                    path_part_char = 0;

                    kmemset(_path, 0, 0x1000);
                    continue;

                }
                if(path_part_char == 0) {
                    path_char++;
                    continue;
                }

                _path[path_part_char+1] = '\0';
                _paths[p->part_count] = _path;
                p->part_count++;
                path_part_char++;
                path_char++;
                
                break;
            } else {
                _path[path_part_char] = path[path_char];
                path_char++;
                path_part_char++;
            }
        }
    }
    return p;
}

void vfs_free_path(path_t* p) {
    uint32_t* a = kmalloc(0x1000);
    kfree((uint32_t)a,0x1000);

    for(uint32_t i = 0; i < p->part_count; i++) {
        kfree((uint32_t)(p->parts[i]),0x1000);
    }
    kfree((uint32_t)p->parts,0x1000);
    kfree((uint32_t)p,0x1000);
}
void vfs_mount(path_t* mount_path) {
    
}