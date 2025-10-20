char* get_mouse_struct() {
    char* mouse_data = (char*)0x00000000;
    __asm__ volatile("mov $0xFF00FF00, %ecx");
    __asm__ volatile("int $0x34");
    __asm__ volatile("mov %%ecx, %0" : "=m"(mouse_data) : : "memory");
    return mouse_data;
}
void setCursorPos(int pos) {
    __asm__ volatile("mov %0, %%ecx" : "=m"(pos) : : "memory");
    __asm__ volatile("int $0x35");
}