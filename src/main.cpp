#include <iostream>
#include "calculator.h"

int main() {
    Calculator calc;                 // створюємо об’єкт
    std::cout << "2 + 3 = " << calc.Add(2, 3) << std::endl;
    return 0;
}

