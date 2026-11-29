#!/bin/bash

if [ -f a.out ]; then
    rm a.out
fi

if clang++ main.cpp Matrix.cpp Vector.cpp -o a.out; then
    echo "Компиляция успешна"
    ./a.out
else
    echo "Ошибка компиляции"
fi
