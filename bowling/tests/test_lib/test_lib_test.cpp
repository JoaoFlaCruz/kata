#include <gtest/gtest.h>
#include "test_lib/test_lib.hpp"

TEST(TestLib, SomaBasica) {
  EXPECT_EQ(test_soma(2, 3), 5);
}

TEST(TestLib, SomaNegativos) {
  EXPECT_EQ(test_soma(-2, -3), -5);
}
