#include <gtest/gtest.h>
#include "calculadora/calculadora.hpp"

TEST(Calculadora, SomaBasica) {
  EXPECT_EQ(calcular("2+3"), 5.0);
}

TEST(Calculadora, Caso1) {
  EXPECT_EQ(calcular("2+3*2-5/2+3"), 2.5);
}

TEST(Calculadora, Caso2) {
  EXPECT_EQ(calcular("0/4"), 0.0);
}

TEST(Calculadora, Caso3) {
  EXPECT_EQ(calcular("4/1+4+6*8"), 56.0);
}

TEST(Calculadora, Caso4) {
  EXPECT_EQ(calcular("1/3"), 0.33);
}

TEST(Calculadora, Caso5) {
  EXPECT_ANY_THROW(calcular("4/0"));
}