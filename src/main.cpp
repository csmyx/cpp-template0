#include <print>
#include <vector>

using namespace std;

int main() {
    std::print("Hello, C++23!\n");
    std::vector v{1, 2, 3};
    for (auto i : v) {
        std::print("{} ", i);
    }
    std::print("\n");
    return 0;
}
