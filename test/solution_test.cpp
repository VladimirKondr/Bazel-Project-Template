#define DOCTEST_CONFIG_IMPLEMENT_WITH_MAIN
#include "doctest/doctest.h"
#include "solution.hpp"

TEST_CASE("get_greeting works") {
    SUBCASE("with empty name") {
        CHECK(get_greeting("") == "Hello, World!");
    }
    SUBCASE("with valid name") {
        CHECK(get_greeting("Gemini") == "Hello, Gemini!");
    }
}
