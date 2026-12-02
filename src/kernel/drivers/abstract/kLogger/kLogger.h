#ifndef KLOGGER_H
#define KLOGGER_H

void kLogger_init();
void kLogger_set_logger(char*);
void kLogger_put_char(char);
void kLogger_put_string(char*);

void kLog(char*, ...);
void kLog_head();
void kLog_exception(char*, ...);

#endif
