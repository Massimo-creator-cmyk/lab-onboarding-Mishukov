#include <iostream>
#include <limits>
#include <string>

// Именованные константы (запрет магических чисел)
constexpr int THRESHOLD_SIMPLE_MAX = 10;
constexpr int THRESHOLD_MODERATE_MAX = 20;

// Перечисление уровней сложности
enum class ComplexityLevel {
    SIMPLE,     // 1-10
    MODERATE,   // 11-20
    HIGH        // > 20
};

// Валидация входных данных
// Цикломатическая сложность ≈ 3
bool validateInput(int nodes, int edges, int components) {
    if (nodes <= 0) {
        std::cout << "Ошибка: количество узлов (N) должно быть > 0\n";
        return false;
    }
    if (edges < 0) {
        std::cout << "Ошибка: количество рёбер (E) должно быть >= 0\n";
        return false;
    }
    if (components <= 0) {
        std::cout << "Ошибка: количество компонентов (P) должно быть > 0\n";
        return false;
    }
    return true;
}

// Расчёт цикломатической сложности
// Цикломатическая сложность = 1 (нет ветвлений)
int calculateMcCabeComplexity(int nodes, int edges, int components) {
    return edges - nodes + 2 * components;
}

// Классификация сложности
// Цикломатическая сложность = 3
ComplexityLevel classifyComplexity(int complexity) {
    if (complexity <= THRESHOLD_SIMPLE_MAX) {
        return ComplexityLevel::SIMPLE;
    }
    if (complexity <= THRESHOLD_MODERATE_MAX) {
        return ComplexityLevel::MODERATE;
    }
    return ComplexityLevel::HIGH;
}

// Вывод результата
// Цикломатическая сложность ≈ 4
void printResult(int complexity, ComplexityLevel level) {
    std::cout << "\n========================================\n";
    std::cout << "Цикломатическая сложность V(G) = " << complexity << "\n";

    switch (level) {
        case ComplexityLevel::SIMPLE:
            std::cout << "Уровень сложности: ПРОСТАЯ (1-10)\n";
            std::cout << "Рекомендация: код легко понимать и поддерживать.\n";
            break;
        case ComplexityLevel::MODERATE:
            std::cout << "Уровень сложности: УМЕРЕННАЯ (11-20)\n";
            std::cout << "Рекомендация: код ещё приемлем, но стоит следить за ростом сложности.\n";
            break;
        case ComplexityLevel::HIGH:
            std::cout << "Уровень сложности: ВЫСОКАЯ (>20)\n";
            std::cout << "Рекомендация: требуется рефакторинг!\n";
            break;
    }
    std::cout << "========================================\n";
}

// Безопасный ввод целого числа
int getValidInteger(const std::string& prompt) {
    int value;
    while (true) {
        std::cout << prompt;
        if (std::cin >> value) {
            return value;
        }
        std::cout << "Ошибка: введено не число. Попробуйте снова.\n";
        std::cin.clear();
        std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
    }
}

int main() {
    std::cout << "=== Расчёт цикломатической сложности (Маккейб) ===\n\n";

    int nodes = getValidInteger("Введите количество узлов графа (N > 0): ");
    int edges = getValidInteger("Введите количество рёбер (E >= 0): ");
    int components = getValidInteger("Введите количество связных компонентов (P > 0): ");

    if (!validateInput(nodes, edges, components)) {
        std::cout << "Программа завершена из-за некорректных данных.\n";
        return 1;
    }

    int complexity = calculateMcCabeComplexity(nodes, edges, components);
    ComplexityLevel level = classifyComplexity(complexity);

    printResult(complexity, level);

    return 0;
}
