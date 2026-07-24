#!/bin/env bash
set -e
set -x

mkdir -p будування
rm -rf будування/*

ціль будування/білка.ллвмір скомпілювати білка.ц
ціль будування/початок.ллвмір скомпілювати початок.ц

clang -o будування/bilka.c.obj -c bilka.c
clang -o будування/білка.ц.obj -c -x ir будування/білка.ллвмір

# білка.ar
llvm-ar rcs будування/білка.ar будування/bilka.c.obj будування/білка.ц.obj

# білка.so
clang -o будування/білка.so -shared -fuse-ld=lld будування/білка.ar

# білка executable
clang -o будування/білка -fuse-ld=lld будування/білка.ar main.c -x ir будування/початок.ллвмір