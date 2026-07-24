#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/types.h>

typedef char п8;
typedef size_t природне;
typedef ssize_t ціле;
typedef struct {
  п8* дані;
  природне розмір;
} ю8;

extern ціле почати(ціле кількість_аргументів, ю8* аргументи);

int main(int argc, char** argv) {
  ю8* аргументи = (ю8*)malloc(argc * sizeof(ю8));

  for (int i = 0; i < argc; i++) {
    аргументи[i].дані = argv[i];
    аргументи[i].розмір = strlen(argv[i]);
  }

  ціле р = почати(argc, аргументи);

  free(аргументи);

  return р;
}