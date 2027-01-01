#ifndef _KSU_HOOK_H
#define _KSU_HOOK_H

#include <linux/types.h>
#include <linux/compiler.h>
#include <linux/uaccess.h>

struct filename;
struct file;

int ksu_handle_execveat(int *fd, struct filename **filename_ptr, void *argv, void *envp, int *flags);
int ksu_handle_faccessat(int *dfd, const char __user **filename_user, int *mode, int *flags);
int ksu_handle_stat(int *dfd, const char __user **filename_user, int *flags);
int __maybe_unused ksu_handle_vfs_read(struct file **file_ptr, char __user **buf_ptr, size_t *count_ptr, loff_t **pos);
int ksu_handle_input_handle_event(unsigned int *type, unsigned int *code, int *value);

#endif
